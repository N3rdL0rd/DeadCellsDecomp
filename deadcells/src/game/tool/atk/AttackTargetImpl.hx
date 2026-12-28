// This file has been completely decompiled.
package tool.atk;

import libs.misc.Bresenham;
import tool.Cooldown.__ClosureCtx_21884;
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
            var parent2: Entity = this.parent;
            if (parent2.life > 0 && !parent2.destroyed) {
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
                dmgBonusMul += cast((cast Data.affix.byId.get("IceDamage") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct, Float);
            }
        }
        if (atk.hasAffix("SlowDamage")) {
            if (this.parent.affects[133].length <= 0) {
                if (this.parent.affects[24].length > 0) {
                    dmgBonusMul += cast((cast Data.affix.byId.get("SlowDamage") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct, Float);
                }
            } else {
                dmgBonusMul += cast((cast Data.affix.byId.get("SlowDamage") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct, Float);
            }
        }
        if (atk.hasAffix("FireDamage")) {
            if (this.parent.affects[88].length > 0) {
                dmgBonusMul += cast((cast Data.affix.byId.get("FireDamage") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct, Float);
            }
        }
        if (atk.dmgType == DamageType.Fire) {
            if (this.parent.affects[94].length > 0) {
                dmgBonusMul += 0.12;
            }
        }
        if (atk.hasAffix("PoisonDamageWeap")) {
            if (this.parent.affects[90].length > 0) {
                dmgBonusMul += cast((cast Data.affix.byId.get("PoisonDamageWeap") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct, Float);
            }
        }
        if (atk.hasAffix("PoisonDamageAct")) {
            if (this.parent.affects[90].length > 0) {
                dmgBonusMul += cast((cast Data.affix.byId.get("PoisonDamageAct") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct, Float);
            }
        }
        if (atk.hasAffix("BleedDamage")) {
            if (this.parent.affects[89].length > 0) {
                dmgBonusMul += cast((cast Data.affix.byId.get("BleedDamage") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct, Float);
            }
        }
        if (atk.hasAffix("ShockDamage")) {
            if (this.parent.affects[91].length > 0) {
                dmgBonusMul += cast((cast Data.affix.byId.get("ShockDamage") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct, Float);
            }
        }
        if (atk.hasAffix("StunDamage")) {
            if (this.parent.affects[8].length > 0) {
                dmgBonusMul += cast((cast Data.affix.byId.get("StunDamage") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct, Float);
            }
        }
        if (atk.hasAffix("RootDamage")) {
            if (this.parent.affects[15].length > 0) {
                dmgBonusMul += cast((cast Data.affix.byId.get("RootDamage") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct, Float);
            }
        }
        if (atk.hasAffix("BlueFireDamage")) {
            if (this.parent.affects[88].length > 0) {
                if (this.parent.affects[94].length > 0) {
                    dmgBonusMul += cast((cast Data.affix.byId.get("BlueFireDamage") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct, Float);
                }
            }
        }
        var n: Int;
        if (atk.hasAffix("QuadDamage")) {
            n = atk.countAffix("QuadDamage");
            if (n > 0) {
                var propsPrct: Null<Float>;
                propsPrct = (cast Data.affix.byId.get("QuadDamage") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct;
                var var280: Float;
                var rangeRng: libs.Rand = null;
                var rangeDeterministic: Bool = false;
                if (propsPrct == null) {
                    var280 = 0.0;
                } else {
                    var typeof2: Type.ValueType;
                    typeof2 = Type.typeof(propsPrct);
                    switch (typeof2) {
                        case TInt, TFloat:
                            var280 = cast(propsPrct, Float);
                        case TBool:
                            var280 = (cast(propsPrct, Bool) == true ? 1.0 : 0.0);
                        case TClass(var28):
                            if (var28 != hl.types.ArrayBase) {
                                if (var28 != String) {
                                    var280 = 0.0;
                                } else {
                                    var var41: String = (propsPrct == null ? null : Std.string(propsPrct));
                                    var280 = cast(Std.parseInt("0x" + var41.substr(1, 999)), Int);
                                }
                            } else {
                                var var31: Array<Float>;
                                var31 = cast cast propsPrct;
                                if (var31.length == 1) {
                                    if (!rangeDeterministic && !Cdb.NO_RANDOM) {
                                        var var296: Float;
                                        var296 = var31[0];
                                        var var34: Float;
                                        if (rangeRng == null) {
                                            var34 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var var306: Float;
                                            var306 = (rangeRng.seed * 16807.0) % 2147483647.0;
                                            rangeRng.seed = var306;
                                            var34 = 0.9 + ((Std.int(var306) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var var318: Float;
                                        var318 = var296 * var34;
                                        var var331: Float = (Type.typeof(var31[0]) == Type.ValueType.TInt ? Std.int((var318 > 0.0 ? var318 + 0.5 : (var318 < 0.0 ? var318 - 0.5 : 0.0))) : var318);
                                        var280 = var331;
                                    } else {
                                        var280 = var31[0];
                                    }
                                } else {
                                    if (rangeDeterministic) {
                                        var280 = (var31[0] + var31[1]) * 0.5;
                                    } else {
                                        if (rangeRng == null) {
                                            var var349: Float;
                                            var349 = var31[0];
                                            var rangeUpper: Float = var31[1];
                                            var280 = var349 + Math.random() * (rangeUpper - var349);
                                        } else {
                                            var var365: Float;
                                            var365 = var31[0];
                                            var var373: Float;
                                            var373 = (rangeRng.seed * 16807.0) % 2147483647.0;
                                            rangeRng.seed = var373;
                                            var280 = var365 + ((Std.int(var373) & 1073741823) : Int) % 10007 / 10007.0 * (var31[1] - var365);
                                        }
                                    }
                                }
                            }
                        default:
                            var280 = 0.0;
                    }
                }
                dmgBonusMul += n * var280;
            }
        }
        if (atk.hasAffix("MoreDamage")) {
            var countAffix2: Int = atk.countAffix("MoreDamage");
            var propsPrct2: Null<Float> = (cast Data.affix.byId.get("MoreDamage") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct;
            var var417: Float;
            var rangeRng2: libs.Rand = null;
            var rangeDeterministic2: Bool = false;
            if (propsPrct2 == null) {
                var417 = 0.0;
            } else {
                var typeof3: Type.ValueType;
                typeof3 = Type.typeof(propsPrct2);
                switch (typeof3) {
                    case TInt, TFloat:
                        var417 = cast(propsPrct2, Float);
                    case TBool:
                        var417 = (cast(propsPrct2, Bool) == true ? 1.0 : 0.0);
                    case TClass(var425):
                        if (var425 != hl.types.ArrayBase) {
                            if (var425 != String) {
                                var417 = 0.0;
                            } else {
                                var var546: String = (propsPrct2 == null ? null : Std.string(propsPrct2));
                                var417 = cast(Std.parseInt("0x" + var546.substr(1, 999)), Int);
                            }
                        } else {
                            var var429: Array<Float>;
                            var429 = cast cast propsPrct2;
                            if (var429.length == 1) {
                                if (!rangeDeterministic2 && !Cdb.NO_RANDOM) {
                                    var var442: Float;
                                    var442 = var429[0];
                                    var var451: Float;
                                    if (rangeRng2 == null) {
                                        var451 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var var456: Float;
                                        var456 = (rangeRng2.seed * 16807.0) % 2147483647.0;
                                        rangeRng2.seed = var456;
                                        var451 = 0.9 + ((Std.int(var456) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var var469: Float;
                                    var469 = var442 * var451;
                                    var var485: Float = (Type.typeof(var429[0]) == Type.ValueType.TInt ? Std.int((var469 > 0.0 ? var469 + 0.5 : (var469 < 0.0 ? var469 - 0.5 : 0.0))) : var469);
                                    var417 = var485;
                                } else {
                                    var417 = var429[0];
                                }
                            } else {
                                if (rangeDeterministic2) {
                                    var417 = (var429[0] + var429[1]) * 0.5;
                                } else {
                                    if (rangeRng2 == null) {
                                        var var503: Float;
                                        var503 = var429[0];
                                        var rangeUpper2: Float = var429[1];
                                        var417 = var503 + Math.random() * (rangeUpper2 - var503);
                                    } else {
                                        var var519: Float;
                                        var519 = var429[0];
                                        var var527: Float;
                                        var527 = (rangeRng2.seed * 16807.0) % 2147483647.0;
                                        rangeRng2.seed = var527;
                                        var417 = var519 + ((Std.int(var527) & 1073741823) : Int) % 10007 / 10007.0 * (var429[1] - var519);
                                    }
                                }
                            }
                        }
                    default:
                        var417 = 0.0;
                }
            }
            dmgBonusMul += countAffix2 * var417;
        }
        if (atk.hasAffix("DoubleDamage")) {
            n = atk.countAffix("DoubleDamage");
            if (n > 0) {
                var propsPrct3: Null<Float>;
                propsPrct3 = (cast Data.affix.byId.get("DoubleDamage") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct;
                var var573: Float;
                var rangeRng3: libs.Rand = null;
                var rangeDeterministic3: Bool = false;
                if (propsPrct3 == null) {
                    var573 = 0.0;
                } else {
                    var typeof4: Type.ValueType;
                    typeof4 = Type.typeof(propsPrct3);
                    switch (typeof4) {
                        case TInt, TFloat:
                            var573 = cast(propsPrct3, Float);
                        case TBool:
                            var573 = (cast(propsPrct3, Bool) == true ? 1.0 : 0.0);
                        case TClass(var581):
                            if (var581 != hl.types.ArrayBase) {
                                if (var581 != String) {
                                    var573 = 0.0;
                                } else {
                                    var var702: String = (propsPrct3 == null ? null : Std.string(propsPrct3));
                                    var573 = cast(Std.parseInt("0x" + var702.substr(1, 999)), Int);
                                }
                            } else {
                                var var585: Array<Float>;
                                var585 = cast cast propsPrct3;
                                if (var585.length == 1) {
                                    if (!rangeDeterministic3 && !Cdb.NO_RANDOM) {
                                        var var598: Float;
                                        var598 = var585[0];
                                        var var607: Float;
                                        if (rangeRng3 == null) {
                                            var607 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var var612: Float;
                                            var612 = (rangeRng3.seed * 16807.0) % 2147483647.0;
                                            rangeRng3.seed = var612;
                                            var607 = 0.9 + ((Std.int(var612) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var var625: Float;
                                        var625 = var598 * var607;
                                        var var641: Float = (Type.typeof(var585[0]) == Type.ValueType.TInt ? Std.int((var625 > 0.0 ? var625 + 0.5 : (var625 < 0.0 ? var625 - 0.5 : 0.0))) : var625);
                                        var573 = var641;
                                    } else {
                                        var573 = var585[0];
                                    }
                                } else {
                                    if (rangeDeterministic3) {
                                        var573 = (var585[0] + var585[1]) * 0.5;
                                    } else {
                                        if (rangeRng3 == null) {
                                            var var659: Float;
                                            var659 = var585[0];
                                            var rangeUpper3: Float = var585[1];
                                            var573 = var659 + Math.random() * (rangeUpper3 - var659);
                                        } else {
                                            var var675: Float;
                                            var675 = var585[0];
                                            var var683: Float;
                                            var683 = (rangeRng3.seed * 16807.0) % 2147483647.0;
                                            rangeRng3.seed = var683;
                                            var573 = var675 + ((Std.int(var683) & 1073741823) : Int) % 10007 / 10007.0 * (var585[1] - var675);
                                        }
                                    }
                                }
                            }
                        default:
                            var573 = 0.0;
                    }
                }
                dmgBonusMul += n * var573;
            }
        }
        if (atk.hasAffix("DoubleDamageFree")) {
            n = atk.countAffix("DoubleDamageFree");
            if (n > 0) {
                var propsPrct4: Null<Float>;
                propsPrct4 = (cast Data.affix.byId.get("DoubleDamageFree") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct;
                var var729: Float;
                var rangeRng4: libs.Rand = null;
                var rangeDeterministic4: Bool = false;
                if (propsPrct4 == null) {
                    var729 = 0.0;
                } else {
                    var typeof5: Type.ValueType;
                    typeof5 = Type.typeof(propsPrct4);
                    switch (typeof5) {
                        case TInt, TFloat:
                            var729 = cast(propsPrct4, Float);
                        case TBool:
                            var729 = (cast(propsPrct4, Bool) == true ? 1.0 : 0.0);
                        case TClass(var737):
                            if (var737 != hl.types.ArrayBase) {
                                if (var737 != String) {
                                    var729 = 0.0;
                                } else {
                                    var var858: String = (propsPrct4 == null ? null : Std.string(propsPrct4));
                                    var729 = cast(Std.parseInt("0x" + var858.substr(1, 999)), Int);
                                }
                            } else {
                                var var741: Array<Float>;
                                var741 = cast cast propsPrct4;
                                if (var741.length == 1) {
                                    if (!rangeDeterministic4 && !Cdb.NO_RANDOM) {
                                        var var754: Float;
                                        var754 = var741[0];
                                        var var763: Float;
                                        if (rangeRng4 == null) {
                                            var763 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var var768: Float;
                                            var768 = (rangeRng4.seed * 16807.0) % 2147483647.0;
                                            rangeRng4.seed = var768;
                                            var763 = 0.9 + ((Std.int(var768) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var var781: Float;
                                        var781 = var754 * var763;
                                        var var797: Float = (Type.typeof(var741[0]) == Type.ValueType.TInt ? Std.int((var781 > 0.0 ? var781 + 0.5 : (var781 < 0.0 ? var781 - 0.5 : 0.0))) : var781);
                                        var729 = var797;
                                    } else {
                                        var729 = var741[0];
                                    }
                                } else {
                                    if (rangeDeterministic4) {
                                        var729 = (var741[0] + var741[1]) * 0.5;
                                    } else {
                                        if (rangeRng4 == null) {
                                            var var815: Float;
                                            var815 = var741[0];
                                            var rangeUpper4: Float = var741[1];
                                            var729 = var815 + Math.random() * (rangeUpper4 - var815);
                                        } else {
                                            var var831: Float;
                                            var831 = var741[0];
                                            var var839: Float;
                                            var839 = (rangeRng4.seed * 16807.0) % 2147483647.0;
                                            rangeRng4.seed = var839;
                                            var729 = var831 + ((Std.int(var839) & 1073741823) : Int) % 10007 / 10007.0 * (var741[1] - var831);
                                        }
                                    }
                                }
                            }
                        default:
                            var729 = 0.0;
                    }
                }
                dmgBonusMul += n * var729;
            }
        }
        if (atk.hasAffix("QuadDamageFree")) {
            n = atk.countAffix("QuadDamageFree");
            if (n > 0) {
                var propsPrct5: Null<Float>;
                propsPrct5 = (cast Data.affix.byId.get("QuadDamageFree") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct;
                var var885: Float;
                var rangeRng5: libs.Rand = null;
                var rangeDeterministic5: Bool = false;
                if (propsPrct5 == null) {
                    var885 = 0.0;
                } else {
                    var typeof6: Type.ValueType;
                    typeof6 = Type.typeof(propsPrct5);
                    switch (typeof6) {
                        case TInt, TFloat:
                            var885 = cast(propsPrct5, Float);
                        case TBool:
                            var885 = (cast(propsPrct5, Bool) == true ? 1.0 : 0.0);
                        case TClass(var893):
                            if (var893 != hl.types.ArrayBase) {
                                if (var893 != String) {
                                    var885 = 0.0;
                                } else {
                                    var var1014: String = (propsPrct5 == null ? null : Std.string(propsPrct5));
                                    var885 = cast(Std.parseInt("0x" + var1014.substr(1, 999)), Int);
                                }
                            } else {
                                var var897: Array<Float>;
                                var897 = cast cast propsPrct5;
                                if (var897.length == 1) {
                                    if (!rangeDeterministic5 && !Cdb.NO_RANDOM) {
                                        var var910: Float;
                                        var910 = var897[0];
                                        var var919: Float;
                                        if (rangeRng5 == null) {
                                            var919 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var var924: Float;
                                            var924 = (rangeRng5.seed * 16807.0) % 2147483647.0;
                                            rangeRng5.seed = var924;
                                            var919 = 0.9 + ((Std.int(var924) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var var937: Float;
                                        var937 = var910 * var919;
                                        var var953: Float = (Type.typeof(var897[0]) == Type.ValueType.TInt ? Std.int((var937 > 0.0 ? var937 + 0.5 : (var937 < 0.0 ? var937 - 0.5 : 0.0))) : var937);
                                        var885 = var953;
                                    } else {
                                        var885 = var897[0];
                                    }
                                } else {
                                    if (rangeDeterministic5) {
                                        var885 = (var897[0] + var897[1]) * 0.5;
                                    } else {
                                        if (rangeRng5 == null) {
                                            var var971: Float;
                                            var971 = var897[0];
                                            var rangeUpper5: Float = var897[1];
                                            var885 = var971 + Math.random() * (rangeUpper5 - var971);
                                        } else {
                                            var var987: Float;
                                            var987 = var897[0];
                                            var var995: Float;
                                            var995 = (rangeRng5.seed * 16807.0) % 2147483647.0;
                                            rangeRng5.seed = var995;
                                            var885 = var987 + ((Std.int(var995) & 1073741823) : Int) % 10007 / 10007.0 * (var897[1] - var987);
                                        }
                                    }
                                }
                            }
                        default:
                            var885 = 0.0;
                    }
                }
                dmgBonusMul += n * var885;
            }
        }
        if (atk.hasAffix("HeavyDamage")) {
            var propsPrct6: Null<Float> = (cast Data.affix.byId.get("HeavyDamage") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct;
            var var1039: Float;
            var rangeRng6: libs.Rand = null;
            var rangeDeterministic6: Bool = false;
            if (propsPrct6 == null) {
                var1039 = 0.0;
            } else {
                var typeof7: Type.ValueType;
                typeof7 = Type.typeof(propsPrct6);
                switch (typeof7) {
                    case TInt, TFloat:
                        var1039 = cast(propsPrct6, Float);
                    case TBool:
                        var1039 = (cast(propsPrct6, Bool) == true ? 1.0 : 0.0);
                    case TClass(var1047):
                        if (var1047 != hl.types.ArrayBase) {
                            if (var1047 != String) {
                                var1039 = 0.0;
                            } else {
                                var var1168: String = (propsPrct6 == null ? null : Std.string(propsPrct6));
                                var1039 = cast(Std.parseInt("0x" + var1168.substr(1, 999)), Int);
                            }
                        } else {
                            var var1051: Array<Float>;
                            var1051 = cast cast propsPrct6;
                            if (var1051.length == 1) {
                                if (!rangeDeterministic6 && !Cdb.NO_RANDOM) {
                                    var var1064: Float;
                                    var1064 = var1051[0];
                                    var var1073: Float;
                                    if (rangeRng6 == null) {
                                        var1073 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var var1078: Float;
                                        var1078 = (rangeRng6.seed * 16807.0) % 2147483647.0;
                                        rangeRng6.seed = var1078;
                                        var1073 = 0.9 + ((Std.int(var1078) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var var1091: Float;
                                    var1091 = var1064 * var1073;
                                    var var1107: Float = (Type.typeof(var1051[0]) == Type.ValueType.TInt ? Std.int((var1091 > 0.0 ? var1091 + 0.5 : (var1091 < 0.0 ? var1091 - 0.5 : 0.0))) : var1091);
                                    var1039 = var1107;
                                } else {
                                    var1039 = var1051[0];
                                }
                            } else {
                                if (rangeDeterministic6) {
                                    var1039 = (var1051[0] + var1051[1]) * 0.5;
                                } else {
                                    if (rangeRng6 == null) {
                                        var var1125: Float;
                                        var1125 = var1051[0];
                                        var rangeUpper6: Float = var1051[1];
                                        var1039 = var1125 + Math.random() * (rangeUpper6 - var1125);
                                    } else {
                                        var var1141: Float;
                                        var1141 = var1051[0];
                                        var var1149: Float;
                                        var1149 = (rangeRng6.seed * 16807.0) % 2147483647.0;
                                        rangeRng6.seed = var1149;
                                        var1039 = var1141 + ((Std.int(var1149) & 1073741823) : Int) % 10007 / 10007.0 * (var1051[1] - var1141);
                                    }
                                }
                            }
                        }
                    default:
                        var1039 = 0.0;
                }
            }
            dmgBonusMul += var1039;
        }
        if (atk.hasAffix("HeavyDamageRare")) {
            var propsPrct7: Null<Float> = (cast Data.affix.byId.get("HeavyDamageRare") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct;
            var var1191: Float;
            var rangeRng7: libs.Rand = null;
            var rangeDeterministic7: Bool = false;
            if (propsPrct7 == null) {
                var1191 = 0.0;
            } else {
                var typeof8: Type.ValueType;
                typeof8 = Type.typeof(propsPrct7);
                switch (typeof8) {
                    case TInt, TFloat:
                        var1191 = cast(propsPrct7, Float);
                    case TBool:
                        var1191 = (cast(propsPrct7, Bool) == true ? 1.0 : 0.0);
                    case TClass(var1199):
                        if (var1199 != hl.types.ArrayBase) {
                            if (var1199 != String) {
                                var1191 = 0.0;
                            } else {
                                var var1320: String = (propsPrct7 == null ? null : Std.string(propsPrct7));
                                var1191 = cast(Std.parseInt("0x" + var1320.substr(1, 999)), Int);
                            }
                        } else {
                            var var1203: Array<Float>;
                            var1203 = cast cast propsPrct7;
                            if (var1203.length == 1) {
                                if (!rangeDeterministic7 && !Cdb.NO_RANDOM) {
                                    var var1216: Float;
                                    var1216 = var1203[0];
                                    var var1225: Float;
                                    if (rangeRng7 == null) {
                                        var1225 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var var1230: Float;
                                        var1230 = (rangeRng7.seed * 16807.0) % 2147483647.0;
                                        rangeRng7.seed = var1230;
                                        var1225 = 0.9 + ((Std.int(var1230) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var var1243: Float;
                                    var1243 = var1216 * var1225;
                                    var var1259: Float = (Type.typeof(var1203[0]) == Type.ValueType.TInt ? Std.int((var1243 > 0.0 ? var1243 + 0.5 : (var1243 < 0.0 ? var1243 - 0.5 : 0.0))) : var1243);
                                    var1191 = var1259;
                                } else {
                                    var1191 = var1203[0];
                                }
                            } else {
                                if (rangeDeterministic7) {
                                    var1191 = (var1203[0] + var1203[1]) * 0.5;
                                } else {
                                    if (rangeRng7 == null) {
                                        var var1277: Float;
                                        var1277 = var1203[0];
                                        var rangeUpper7: Float = var1203[1];
                                        var1191 = var1277 + Math.random() * (rangeUpper7 - var1277);
                                    } else {
                                        var var1293: Float;
                                        var1293 = var1203[0];
                                        var var1301: Float;
                                        var1301 = (rangeRng7.seed * 16807.0) % 2147483647.0;
                                        rangeRng7.seed = var1301;
                                        var1191 = var1293 + ((Std.int(var1301) & 1073741823) : Int) % 10007 / 10007.0 * (var1203[1] - var1293);
                                    }
                                }
                            }
                        }
                    default:
                        var1191 = 0.0;
                }
            }
            dmgBonusMul += var1191;
        }
        if (atk.hitResult == HitResult.Critical && atk.hasAffix("SuperCrit")) {
            var countAffix3: Int = atk.countAffix("SuperCrit");
            var propsPrct8: Float = cast((cast Data.affix.byId.get("SuperCrit") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct, Float);
            dmgBonusMul += countAffix3 * propsPrct8;
        }
        if (atk.hitResult == HitResult.Critical && atk.hasAffix("HeavyCrit")) {
            var countAffix4: Int = atk.countAffix("HeavyCrit");
            var propsPrct9: Float = cast((cast Data.affix.byId.get("HeavyCrit") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct, Float);
            dmgBonusMul += countAffix4 * propsPrct9;
        }
        if (atk.hitResult == HitResult.Critical && atk.hasAffix("MegaCrit")) {
            var countAffix5: Int = atk.countAffix("MegaCrit");
            var propsPrct10: Float = cast((cast Data.affix.byId.get("MegaCrit") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct, Float);
            dmgBonusMul += countAffix5 * propsPrct10;
        }
        return dmgBonusMul;
    }

    public function computeBonusAdd(atk: tool.atk.AttackData): Float {
        return 0.0;
    }

    public function computeReduceMul(atk: tool.atk.AttackData): Float {
        var dmgReduceMul: Float = 1.0 * this.parent.getDamageReduction(atk);
        if (atk.carrier != null && atk.hitResult == HitResult.Partial) {
            if (this.parent.affects[99].length > 0) {
                dmgReduceMul *= 1.0 - (this.parent : Dynamic).getHighestAffectValue(99);
            } else {
                if (atk.hitResult == HitResult.Partial) {
                    if (this.parent.affects[98].length > 0) {
                        dmgReduceMul *= 1.0 - (this.parent : Dynamic).getHighestAffectValue(98);
                    } else {
                        if (atk.hitResult == HitResult.Partial) {
                            if (this.parent.affects[101].length > 0) {
                                dmgReduceMul *= 1.0 - (this.parent : Dynamic).getHighestAffectValue(101);
                            }
                        }
                    }
                } else {
                    if (atk.hitResult == HitResult.Partial) {
                        if (this.parent.affects[101].length > 0) {
                            dmgReduceMul *= 1.0 - (this.parent : Dynamic).getHighestAffectValue(101);
                        }
                    }
                }
            }
        } else {
            if (atk.hitResult == HitResult.Partial) {
                if (this.parent.affects[98].length > 0) {
                    dmgReduceMul *= 1.0 - (this.parent : Dynamic).getHighestAffectValue(98);
                } else {
                    if (atk.hitResult == HitResult.Partial) {
                        if (this.parent.affects[101].length > 0) {
                            dmgReduceMul *= 1.0 - (this.parent : Dynamic).getHighestAffectValue(101);
                        }
                    }
                }
            } else {
                if (atk.hitResult == HitResult.Partial) {
                    if (this.parent.affects[101].length > 0) {
                        dmgReduceMul *= 1.0 - (this.parent : Dynamic).getHighestAffectValue(101);
                    }
                }
            }
        }
        if (this.parent.affects[120].length > 0) {
            dmgReduceMul *= 1.0 - (this.parent : Dynamic).getHighestAffectValue(120);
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
            (this.parent : Dynamic).removeAllAffects(86);
        }
        if (atk.isSuccess()) {
            var var26: Float;
            var var90: Bool;
            if (!atk.hasTag(27) && atk.hasAffix("PoisonOnHit")) {
                var parentCd: tool.Cooldown;
                parentCd = this.parent.cd;
                var parentCd2: tool.Cooldown;
                parentCd2 = this.parent.cd;
                var var73: Float;
                var73 = cast((cast Data.affix.byId.get("PoisonOnHit") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.coolDown, Float) * parentCd2.baseFps;
                var var25: Bool;
                if (parentCd.fastCheck.exists(-1923088384)) {
                    var25 = true;
                } else {
                    var26 = Math.ffloor(var73 * 1000.0);
                    var26 /= 1000.0;
                    var get2: tool.Cooldown.CdInst;
                    get2 = parentCd.fastCheck.get(-1923088384);
                    if (get2 == null || !(var26 < get2.frames) || !false) {
                        if (var26 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                parentCd.cdList.remove(get2);
                                get2.frames = 0.0;
                                parentCd.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var26;
                            } else {
                                var cdInst: tool.Cooldown.CdInst;
                                cdInst = new tool.Cooldown.CdInst(-1923088384, var26);
                                parentCd.fastCheck.set(-1923088384, cdInst);
                                parentCd.cdList.push(cdInst);
                            }
                        }
                    }
                    var25 = false;
                }
                var90 = !var25;
            } else {
                var90 = false;
            }
            if (var90) {
                var parent2: Entity;
                parent2 = this.parent;
                var propsDuration: Float;
                propsDuration = cast((cast Data.affix.byId.get("PoisonOnHit") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.duration, Float);
                var var5: Float;
                var5 = Const.scaleHeroValueToTier((cast Data.affix.byId.get("PoisonOnHit") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.dps, atk.sourceTier);
                var5 *= atk.dmgMultiplier;
                parent2.setAffectS(90, propsDuration, var5, null);
            }
            var var27: Float;
            var var149: Bool;
            if (atk.hasAffix("BleedOnHit")) {
                var parentCd3: tool.Cooldown;
                parentCd3 = this.parent.cd;
                var parentCd4: tool.Cooldown;
                parentCd4 = this.parent.cd;
                var var128: Float;
                var128 = cast((cast Data.affix.byId.get("BleedOnHit") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.coolDown, Float) * parentCd4.baseFps;
                var var132: Bool;
                if (parentCd3.fastCheck.exists(-1920991232)) {
                    var132 = true;
                } else {
                    var27 = Math.ffloor(var128 * 1000.0);
                    var27 /= 1000.0;
                    var get3: tool.Cooldown.CdInst;
                    get3 = parentCd3.fastCheck.get(-1920991232);
                    if (get3 == null || !(var27 < get3.frames) || !false) {
                        if (var27 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                parentCd3.cdList.remove(get3);
                                get3.frames = 0.0;
                                parentCd3.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var27;
                            } else {
                                var cdInst2: tool.Cooldown.CdInst;
                                cdInst2 = new tool.Cooldown.CdInst(-1920991232, var27);
                                parentCd3.fastCheck.set(-1920991232, cdInst2);
                                parentCd3.cdList.push(cdInst2);
                            }
                        }
                    }
                    var132 = false;
                }
                var149 = !var132;
            } else {
                var149 = false;
            }
            if (var149) {
                var parent3: Entity;
                parent3 = this.parent;
                var propsDuration2: Float;
                propsDuration2 = cast((cast Data.affix.byId.get("BleedOnHit") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.duration, Float);
                var26 = Const.scaleHeroValueToTier((cast Data.affix.byId.get("BleedOnHit") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.dps, atk.sourceTier);
                var26 *= atk.dmgMultiplier;
                parent3.setAffectS(89, propsDuration2, var26, null);
            }
            var var32: Float;
            var var209: Bool;
            if (atk.hasAffix("FireOnHit")) {
                var parentCd5: tool.Cooldown;
                parentCd5 = this.parent.cd;
                var parentCd6: tool.Cooldown;
                parentCd6 = this.parent.cd;
                var var188: Float;
                var188 = cast((cast Data.affix.byId.get("FireOnHit") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.coolDown, Float) * parentCd6.baseFps;
                var var192: Bool;
                if (parentCd5.fastCheck.exists(-1918894080)) {
                    var192 = true;
                } else {
                    var32 = Math.ffloor(var188 * 1000.0);
                    var32 /= 1000.0;
                    var get4: tool.Cooldown.CdInst;
                    get4 = parentCd5.fastCheck.get(-1918894080);
                    if (get4 == null || !(var32 < get4.frames) || !false) {
                        if (var32 <= 0.0 && get4 != null) {
                            if (get4 != null) {
                                parentCd5.cdList.remove(get4);
                                get4.frames = 0.0;
                                parentCd5.fastCheck.remove(get4.k);
                            }
                        } else {
                            if (get4 != null) {
                                get4.frames = var32;
                            } else {
                                var cdInst3: tool.Cooldown.CdInst;
                                cdInst3 = new tool.Cooldown.CdInst(-1918894080, var32);
                                parentCd5.fastCheck.set(-1918894080, cdInst3);
                                parentCd5.cdList.push(cdInst3);
                            }
                        }
                    }
                    var192 = false;
                }
                var209 = !var192;
            } else {
                var209 = false;
            }
            if (var209) {
                var parent4: Entity;
                parent4 = this.parent;
                var propsDuration3: Float;
                propsDuration3 = cast((cast Data.affix.byId.get("FireOnHit") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.duration, Float);
                var27 = Const.scaleHeroValueToTier((cast Data.affix.byId.get("FireOnHit") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.dps, atk.sourceTier);
                var27 *= atk.dmgMultiplier;
                parent4.setAffectS(88, propsDuration3, var27, null);
            }
            var var269: Bool;
            if (atk.hasAffix("SuperBleedOnCrit") && atk.hitResult == HitResult.Critical) {
                var parentCd7: tool.Cooldown;
                parentCd7 = this.parent.cd;
                var parentCd8: tool.Cooldown;
                parentCd8 = this.parent.cd;
                var var248: Float;
                var248 = cast((cast Data.affix.byId.get("SuperBleedOnCrit") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.coolDown, Float) * parentCd8.baseFps;
                var var252: Bool;
                if (parentCd7.fastCheck.exists(-1920991232)) {
                    var252 = true;
                } else {
                    parentCd7._setF(-1920991232, var248, false);
                    var252 = false;
                }
                var269 = !var252;
            } else {
                var269 = false;
            }
            if (var269) {
                var parent5: Entity;
                parent5 = this.parent;
                var propsDuration4: Float;
                propsDuration4 = cast((cast Data.affix.byId.get("SuperBleedOnCrit") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.duration, Float);
                var32 = Const.scaleHeroValueToTier((cast Data.affix.byId.get("SuperBleedOnCrit") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.dps, atk.sourceTier);
                var32 *= atk.dmgMultiplier;
                parent5.setAffectS(130, propsDuration4, var32, null);
            }
            if (atk.hasAffix("Oil")) {
                this.parent.setAffectS(94, cast((cast Data.affix.byId.get("Oil") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.duration, Float), cast 0, null);
            }
            if (atk.hasAffix("RandomEffect")) {
                var random2: Int;
                random2 = Std.random(9);
                var parent6: Entity;
                var var385: Float;
                var propsDuration5: Null<Float>;
                var parent7: Entity;
                var var422: Float;
                var propsDuration6: Null<Float>;
                var parent8: Entity;
                var var445: Float;
                var propsDuration7: Null<Float>;
                switch (random2) {
                    case 0:
                        this.parent.setAffectS(8, cast((cast Data.affix.byId.get("HeavyStun") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.duration, Float) * this.parent.getDiminishingFactor(6, 5, 12, null));
                    case 1:
                        this.parent.setAffectS(15, cast((cast Data.affix.byId.get("DeathRoot") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.duration, Float));
                    case 2:
                        this.parent.setAffectS(23, cast((cast Data.affix.byId.get("DeathFreeze") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.duration, Float));
                    case 3:
                        this.parent.setAffectS(133, cast((cast Data.affix.byId.get("HeavyDeathThaw") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.duration, Float), cast 1, null);
                    case 4:
                        parent6 = this.parent;
                        var385 = Const.scaleHeroValueToTier((cast Data.affix.byId.get("FireOnHit") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.dps, atk.sourceTier) * atk.dmgMultiplier;
                        propsDuration5 = (cast Data.affix.byId.get("FireOnHit") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.duration;
                        parent6.setAffectS(88, var385, propsDuration5, null);
                    case 5:
                        this.parent.setAffectS(94, cast((cast Data.affix.byId.get("Oil") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.duration, Float), cast 0, null);
                    case 6:
                        parent7 = this.parent;
                        var422 = Const.scaleHeroValueToTier((cast Data.affix.byId.get("PoisonOnHit") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.dps, atk.sourceTier) * atk.dmgMultiplier;
                        propsDuration6 = (cast Data.affix.byId.get("PoisonOnHit") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.duration;
                        parent7.setAffectS(90, var422, propsDuration6, null);
                    case 7:
                        parent8 = this.parent;
                        var445 = Const.scaleHeroValueToTier((cast Data.affix.byId.get("BleedOnHit") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.dps, atk.sourceTier) * atk.dmgMultiplier;
                        propsDuration7 = (cast Data.affix.byId.get("BleedOnHit") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.duration;
                        parent8.setAffectS(89, var445, propsDuration7, null);
                    case 8:
                        this.parent.setAffectS(91, Const.scaleHeroValueToTier((cast Data.affix.byId.get("RandomEffect") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.power, atk.sourceTier) * atk.dmgMultiplier, cast 3, null);
                    default:
                        tool.log.LogUtils.logError("Random effect length too large, pls change irnd range", cast { fileName: "src/tool/atk/AttackTarget.hx", lineNumber: 319, className: "tool.atk.AttackTargetImpl", methodName: "postHitResultUpdate" });
                }
            }
            if (this.parent._level != null && atk.hasAffix("PoisonCloudOnHit")) {
                var inf: { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; };
                inf = Data.affix.byId.get("PoisonCloudOnHit");
                Bresenham.iterateDisc(this.parent.cx, this.parent.cy, Std.int(cast(inf.props.radius, Float)), (__lam0: Int, __lam1: Int) -> __anon_35950(__ClosureCtx_21884.Ctx(atk, inf, this), __lam0, __lam1));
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
            var var24: Float = (this.parent.dir == 1 ? Math.PI : 0.0);
            var var12: Float = ang;
            while (var12 < -3.141592653589793) {
                var12 += 6.283185307179586;
            }
            while (var12 > 3.141592653589793) {
                var12 -= 6.283185307179586;
            }
            var var30: Float = var24;
            while (var30 < -3.141592653589793) {
                var30 += 6.283185307179586;
            }
            while (var30 > 3.141592653589793) {
                var30 -= 6.283185307179586;
            }
            var var36: Float = var12 - var30;
            while (var36 < -3.141592653589793) {
                var36 += 6.283185307179586;
            }
            while (var36 > 3.141592653589793) {
                var36 -= 6.283185307179586;
            }
            if (Math.PI * 0.4 >= (var36 < 0.0 ? -var36 : var36)) {
                return true;
            }
            return false;
        }
        var var19: Bool;
        if (source != null) {
            var parent2: Entity = this.parent;
            var var49: Int = (source == null ? parent2.dir : ((source.cx + source.xr) * 24.0 < (parent2.cx + parent2.xr) * 24.0 ? -1 : 1));
            var19 = var49 == this.parent.dir;
        } else {
            var19 = false;
        }
        if (var19) {
            return true;
        }
        return false;
    }

    public function onAffectChange(x: Int, isActive: Bool): Void {
    }

    public static function __anon_35950(atk: __ClosureCtx_21884, inf: Int, this_: Int): Void {
        if ((switch (atk) { case __ClosureCtx_21884.Ctx(_, _, __param): __param; }).parent.sightCheckCase(inf, this_, false, null)) {
            (switch (atk) { case __ClosureCtx_21884.Ctx(_, _, __param): __param; }).parent._level.addAreaAffectS(inf, this_, (0.7 + Math.random() * 0.5) * cast((switch (atk) { case __ClosureCtx_21884.Ctx(_, __param, _): __param; }).props.aoeDuration, Float), 90, cast((switch (atk) { case __ClosureCtx_21884.Ctx(_, __param, _): __param; }).props.duration, Float), Const.scaleHeroValueToTier((switch (atk) { case __ClosureCtx_21884.Ctx(_, __param, _): __param; }).props.dps, (switch (atk) { case __ClosureCtx_21884.Ctx(__param, _, _): __param; }).sourceTier) * (switch (atk) { case __ClosureCtx_21884.Ctx(__param, _, _): __param; }).dmgMultiplier, null);
        }
    }
}

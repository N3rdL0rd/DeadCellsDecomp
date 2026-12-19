// This file has been completely decompiled.
package tool.atk;

interface AttackSource {
    function updateAffixes(a0: tool.atk.AttackData): Void;
    function preAttack(a0: tool.atk.AttackData): Void;
    function postHitResultUpdate(a0: tool.atk.AttackData, a1: Entity): Void;
    function onHitInit(a0: tool.atk.AttackData): Void;
    function onHit(a0: tool.atk.AttackData, a1: Entity): Void;
    function computeReduceMul(a0: tool.atk.AttackData, a1: Entity): Float;
    function computeExtraBonusMul(a0: tool.atk.AttackData, a1: Entity): Float;
    function computeBonusMul(a0: tool.atk.AttackData, a1: Entity): Float;
    function computeBonusAdd(a0: tool.atk.AttackData, a1: Entity): Float;
}

class AttackSourceImpl<T:Entity> implements tool.atk.AttackSource {
    public var parent: T;

    public function new(parent: T) {
        this.parent = parent;
    }

    public function onHitInit(atk: tool.atk.AttackData): Void {
    }

    public function preAttack(atk: tool.atk.AttackData): Void {
    }

    public function updateAffixes(atk: tool.atk.AttackData): Void {
    }

    public function computeBonusMul(atk: tool.atk.AttackData, target: Entity): Float {
        var dmgBonusMul: Float = 0.0;
        if (atk.carrier != null || atk.hasTag(14)) {
            if (this.parent.affects[83].length > 0) {
                dmgBonusMul += 0.5;
                (this.parent : Dynamic).removeAllAffects(83);
            }
        }
        var var16: Bool;
        if (atk.hasAffix("FullLifeDamage")) {
            var parent2: Entity = this.parent;
            var16 = parent2.life >= parent2.maxLife;
        } else {
            var16 = false;
        }
        if (var16) {
            dmgBonusMul += cast((cast Data.affix.byId.get("FullLifeDamage") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct, Float);
        }
        if (!atk.hasTag(13)) {
            if (this.parent.affects[50].length > 0 && !atk.hasTag(12)) {
                dmgBonusMul += cast((cast Data.affix.byId.get("CounterAttack") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct, Float);
                (this.parent : Dynamic).removeAllAffects(50);
            }
        }
        return dmgBonusMul;
    }

    public function computeExtraBonusMul(atk: tool.atk.AttackData, target: Entity): Float {
        return 1.0;
    }

    public function computeBonusAdd(atk: tool.atk.AttackData, target: Entity): Float {
        return 0.0;
    }

    public function computeReduceMul(atk: tool.atk.AttackData, target: Entity): Float {
        return 1.0;
    }

    public function postHitResultUpdate(atk: tool.atk.AttackData, target: Entity): Void {
        if (atk.isSuccess() && atk.hasAffix("OvershieldOnCrit") && atk.hitResult == HitResult.Critical) {
            var inf: { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; } = Data.affix.byId.get("OvershieldOnCrit");
            this.parent.setAffectS(125, cast(inf.props.duration, Float), this.parent.maxLife * cast(inf.props.prct, Float), null);
        }
    }

    public function onHit(atk: tool.atk.AttackData, target: Entity): Void {
    }
}

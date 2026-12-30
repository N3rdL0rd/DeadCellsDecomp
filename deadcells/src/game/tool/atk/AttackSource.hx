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
            this.parent.removeAllAffects(83);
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
        dmgBonusMul += cast((cast Data.affix.byId.get("FullLifeDamage") : Rows.AffixRow).props.prct, Float);
    }
    if (!atk.hasTag(13)) {
        if (this.parent.affects[50].length > 0 && !atk.hasTag(12)) {
            dmgBonusMul += cast((cast Data.affix.byId.get("CounterAttack") : Rows.AffixRow).props.prct, Float);
            this.parent.removeAllAffects(50);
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
            var inf: Rows.AffixRow = Data.affix.byId.get("OvershieldOnCrit");
            this.parent.setAffectS(125, cast(inf.props.duration, Float), this.parent.maxLife * cast(inf.props.prct, Float), null);
        }
    }

    public function onHit(atk: tool.atk.AttackData, target: Entity): Void {
    }
}

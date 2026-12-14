// This file has been completely decompiled.
package tool.atk.atkSources;

class MobAttackSource extends tool.atk.AttackSource.AttackSourceImpl {
    public function new(parent: en.Mob) {
        super(parent);
    }

    public override function computeReduceMul(atk: tool.atk.AttackData, target: Entity): Float {
        var dmgReduceMul: Float = super.computeReduceMul(atk, target);
        dmgReduceMul *= Main.ME.options.assistMode.enemyDamage;
        return dmgReduceMul;
    }

    public override function postHitResultUpdate(atk: tool.atk.AttackData, target: Entity): Void {
        super.postHitResultUpdate(atk, target);
        if (atk.hasTag(18) || atk.source != null && atk.carrier == null && !atk.hasTag(14) && !atk.hasTag(29)) {
            if ((cast this.parent : en.Mob).affects[48].length > 0) {
                (cast this.parent : en.Mob).removeAllAffects(48);
            }
        }
    }
}

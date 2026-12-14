// This file has been completely decompiled.
package tool.atk.atkSources;

class TrapAttackSource extends tool.atk.AttackSource.AttackSourceImpl {
    public function new(parent: en.LevelTrap) {
        super(parent);
    }

    public override function computeReduceMul(atk: tool.atk.AttackData, target: Entity): Float {
        var dmgReduceMul: Float = super.computeReduceMul(atk, target);
        dmgReduceMul *= Main.ME.options.assistMode.trapDamage;
        return dmgReduceMul;
    }
}

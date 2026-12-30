// This file has been completely decompiled.
package en.inter;
class TriggerTrapPressurePlate extends en.inter.PressurePlate {
    @:generated public static var __eclids: Array<Int> = [26873, 35861, 47977, 38538];

    @:s public var linkedTrap: en.ltrap.TriggerTrap;

    public function new(lvl: pr.Level, x: Int, y: Int, trap: en.ltrap.TriggerTrap) {
        super(lvl, x, y);
        this.linkedTrap = trap;
    }

    public override function dispose(): Void {
        super.dispose();
        this.linkedTrap = null;
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return false;
    }

    public override function postUpdate(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(423624704, 99999.0 * this.cd.baseFps, false);
        super.postUpdate();
    }

    public override function execute(by: Entity): Void {
        if (this.linkedTrap != null) {
            this.linkedTrap.trigger();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.TriggerTrapPressurePlate.__eclids;
    }
}

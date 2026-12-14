// This file has been completely decompiled.
package pr.infection;

class FasterAggressiveTeleport extends pr.infection.VariableInfectionRule {
    public function new(infection: pr.Infection, ruleId: String, variable: { var isActive: Bool; var value: Float; }) {
        super(infection, ruleId, variable, "aggroTeleportCharge");
    }

    public override function checkData(): Void {
        if (this.infos.props.aggroTeleportCharge == null) {
            throw "Cannot init a FasterAggressiveTeleport without the props \"aggroTeleportCharge\" set.";
        }
    }

    public override function onActivate(): Void {
        super.onActivate();
        if (super.get_game().curLevel != null) {
            for (mob in (cast pr.Level.inlineL41(super.get_game().curLevel.entitiesByClass, 32068) : Array<en.Mob>)) {
                mob.setChargeTimerForAggressiveTeleport(this.variable.value);
            }
        }
    }

    public override function onDeactivate(): Void {
        super.onDeactivate();
        if (super.get_game().curLevel != null) {
            for (mob in (cast pr.Level.inlineL41(super.get_game().curLevel.entitiesByClass, 32068) : Array<en.Mob>)) {
                mob.resetChargeTimerForAggressiveTeleport();
            }
        }
    }
}

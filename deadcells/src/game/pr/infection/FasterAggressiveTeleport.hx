// This file has been completely decompiled.
package pr.infection;

import pr.Infection.InfectionModifier;

class FasterAggressiveTeleport extends pr.infection.VariableInfectionRule {
    public function new(infection: pr.Infection, ruleId: String, variable: InfectionModifier) {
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
            for (mob in (cast (cast super.get_game().curLevel.getEntities(en.Mob)) : Array<en.Mob>)) {
                mob.setChargeTimerForAggressiveTeleport(this.variable.value);
            }
        }
    }

    public override function onDeactivate(): Void {
        super.onDeactivate();
        if (super.get_game().curLevel != null) {
            for (mob in (cast (cast super.get_game().curLevel.getEntities(en.Mob)) : Array<en.Mob>)) {
                mob.resetChargeTimerForAggressiveTeleport();
            }
        }
    }
}

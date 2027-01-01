// This file has been completely decompiled.
package pr.infection;

import pr.Infection.InfectionModifier;

class VariableInfectionRule extends pr.InfectionRule {
    public var propName: String;
    public var variable: InfectionModifier;

    public function new(infection: pr.Infection, ruleId: String, variable: InfectionModifier, propName: String) {
        this.propName = propName;
        this.variable = variable;
        super(infection, ruleId);
    }

    public override function checkData(): Void {
        if (Reflect.field(this.infos.props, this.propName) == null) {
            throw "Cannot init this rule without the props \"" + this.propName + "\" set.";
        }
    }

    public override function onActivate(): Void {
        this.variable.isActive = true;
        this.variable.value = cast(Reflect.field(this.infos.props, this.propName), Float);
    }

    public override function onDeactivate(): Void {
        this.variable.isActive = false;
    }
}

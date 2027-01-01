// This file has been completely decompiled.
package pr;

import libs.Process;

class InfectionRule extends Process {
    public var isActive: Bool;
    public var infection: pr.Infection;
    public var infos: Data.InfectionRule;
    public var ruleId: String;

    public function new(infection: pr.Infection, ruleId: String) {
        super(infection);
        this.infection = infection;
        this.ruleId = ruleId;
        this.infos = Data.infectionRule.byId.get(ruleId);
        this.checkData();
    }

    public var game(get, never): pr.Game;
    public function get_game(): pr.Game {
        return pr.Game.ME;
    }

    public function activate(): Void {
        if (this.isActive) {
            return;
        }
        this.isActive = true;
        this.onActivate();
    }

    public function deactivate(): Void {
        if (!this.isActive) {
            return;
        }
        this.isActive = false;
        this.onDeactivate();
    }

    public override function init(): Void {
        super.init();
        this.isActive = false;
    }

    public override function update(): Void {
        super.update();
        if (this.isActive) {
            this.onActiveUpdate();
        }
    }

    public function checkData(): Void {
    }

    public function onActivate(): Void {
    }

    public function onDeactivate(): Void {
    }

    public function onActiveUpdate(): Void {
    }
}

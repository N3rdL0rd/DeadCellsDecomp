// This file has been completely decompiled.
package pr;

import libs.Process;

class InfectionRule extends Process {
    public var isActive: Bool;
    public var infection: pr.Infection;
    public var infos: { @:optional var description: String; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var isActive: Bool; @:optional var maxTier: Null<Int>; @:optional var minTier: Null<Int>; @:optional var props: { @:optional var aggroTeleportCharge: Null<Float>; @:optional var alertRange: Null<Int>; @:optional var heroDamageBonus: Null<Float>; @:optional var maxEliteTransformationCD: Null<Float>; @:optional var maxMobSpawningCD: Null<Float>; @:optional var minEliteTransformationCD: Null<Float>; @:optional var minMobSpawningCD: Null<Float>; @:optional var mobDamageBonus: Null<Float>; @:optional var speedMultiplierValue: Null<Float>; @:optional var value: Null<Float>; @:optional var volteDividerValue: Null<Float>; }; @:optional var ruleId: String; @:optional var title: String; };
    public var ruleId: String;

    public function new(infection: pr.Infection, ruleId: String) {
        super(infection);
        this.infection = infection;
        this.ruleId = ruleId;
        this.infos = Data.infectionRule.byId.get(ruleId);
        this.checkData();
    }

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

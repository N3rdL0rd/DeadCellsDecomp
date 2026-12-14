// This file has been completely decompiled.
class AssistModeData {
    public var enabled: Bool;
    public var continueEnabled: Bool;
    public var gameContinue: Int;
    public var easyParry: Bool;
    public var easyTrap: Bool;
    public var revealMap: Bool;
    public var trapDamage: Float;
    public var enemyHealth: Float;
    public var enemyDamage: Float;
    public var lockMimicSpawn: Bool;
    public var modeAuto: Bool;
    public var autoBreakDoors: Bool;
    public var slowerMobs: Bool;

    public function new(data: Dynamic) {
        this.slowerMobs = false;
        this.autoBreakDoors = false;
        this.modeAuto = false;
        this.lockMimicSpawn = false;
        this.enemyDamage = 1.0;
        this.enemyHealth = 1.0;
        this.trapDamage = 1.0;
        this.revealMap = false;
        this.easyTrap = false;
        this.easyParry = false;
        this.gameContinue = 0;
        this.continueEnabled = false;
        this.enabled = false;
        if (data != null) {
            this.clone(data);
        }
    }

    public function clone(data: Dynamic): Void {
        this.enabled = cast((data : Dynamic).enabled, Bool);
        this.continueEnabled = cast((data : Dynamic).continueEnabled, Bool);
        this.gameContinue = cast((data : Dynamic).gameContinue, Int);
        this.easyParry = cast((data : Dynamic).easyParry, Bool);
        this.easyTrap = cast((data : Dynamic).easyTrap, Bool);
        this.revealMap = cast((data : Dynamic).revealMap, Bool);
        this.trapDamage = cast((data : Dynamic).trapDamage, Float);
        this.enemyHealth = cast((data : Dynamic).enemyHealth, Float);
        this.enemyDamage = cast((data : Dynamic).enemyDamage, Float);
        this.modeAuto = cast((data : Dynamic).modeAuto, Bool);
        this.autoBreakDoors = cast((data : Dynamic).autoBreakDoors, Bool);
    }
}

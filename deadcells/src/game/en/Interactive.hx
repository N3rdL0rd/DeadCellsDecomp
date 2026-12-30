// This file has been completely decompiled.
package en;

class Interactive extends Entity {
    @:generated public static var __eclids: Array<Int> = [47977, 38538];

    @:s public var triggerability: Triggerability;
    @:s public var triggerId: String;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.hei = 24.0;
        this.baseWeight = 0.0;
        this.triggerability = Triggerability.Never;
        this.triggerId = null;
        this.setAffectS(21, 99999.0);
        this.setAffectS(18, 99999.0);
        this.colLayer = 4;
    }

    public function onDistantTrigger(trigger: en.Interactive, by: Entity): Void {
    }

    public override function dispose(): Void {
        super.dispose();
    }

    public override function setAffectS(x: Int, sec: Float, val: Float = 0.0, ignoreResist: Null<Bool> = false): Void {
        switch (x) {
            case 8, 23, 88, 89, 90, 91, 92, 93, 94, 95, 102, 103, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 137:
            case 96, 97, 98, 99, 100, 101, 104, 105:
                super.setAffectS(x, sec, val, ignoreResist);
            default:
                super.setAffectS(x, sec, val, ignoreResist);
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        if (by.collisionMode != CollisionMode.Ladder && by.collisionMode != CollisionMode.WallGrab) {
            return !by.cd.fastCheck.exists(354418688);
        }
        return false;
    }

    public function canBeActivatedByHomunculus(by: en.Homunculus): Bool {
        return false;
    }

    public function onActivateHomunculus(by: en.Homunculus): Void {
    }

    public function onFocusHomunculus(by: en.Homunculus): Void {
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.Interactive.__eclids;
    }
}

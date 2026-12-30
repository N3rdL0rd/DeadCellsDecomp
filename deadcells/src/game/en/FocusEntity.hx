// This file has been completely decompiled.
package en;

class FocusEntity extends Entity {
    @:generated public static var __eclids: Array<Int> = [8781, 38538];

    @:s public var isActive: Bool;
    @:s public var focusThroughCollision: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, shouldFocusThroughCollision: Bool = false) {
        super(lvl, x, y);
        this.radius = 36.0;
        this.hei = this.radius * 2.0;
        super.set_targetable(false);
        super.disableAllPhysics();
        this.isActive = true;
        this.focusThroughCollision = shouldFocusThroughCollision;
        this.colLayer = 0;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.FocusEntity.__eclids;
    }
}

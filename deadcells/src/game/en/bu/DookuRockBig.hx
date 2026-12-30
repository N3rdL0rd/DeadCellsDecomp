// This file has been completely decompiled.
package en.bu;

class DookuRockBig extends en.bu.DookuRock {
    @:generated public static var __eclids: Array<Int> = [4200, 57876, 1428, 38538];

    public var SCALE: Int = 2;

    public function new(from: Entity, atk: tool.atk.AttackData) {
        super(from, atk);
        this.radius *= this.SCALE;
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.sprScaleX = this.sprScaleY = this.SCALE;
    }

    public override function onTouchDookuBreakableFloor(pf: en.inter.DookuBreakableFloor): Void {
        super.onTouchDookuBreakableFloor(pf);
        pf.killPf(null);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.DookuRockBig.__eclids;
    }
}

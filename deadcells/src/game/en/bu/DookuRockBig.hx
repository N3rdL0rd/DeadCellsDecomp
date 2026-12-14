// This file has been completely decompiled.
package en.bu;

class DookuRockBig extends en.bu.DookuRock {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.DookuRockBig);
    public static var __eclids: Array<Int> = [4200, 57876, 1428, 38538];

    public var SCALE: Int;

    public function new(from: Entity, atk: tool.atk.AttackData) {
        this.SCALE = 2;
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

    public override function getCLID(): Int {
        return en.bu.DookuRockBig.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.SCALE = 2;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.DookuRockBig.__eclids;
    }
}

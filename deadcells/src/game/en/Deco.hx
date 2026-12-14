// This file has been completely decompiled.
package en;

class Deco extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.Deco);
    public static var __eclids: Array<Int> = [56110, 38538];

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.hei = 72.0;
        this.radius = 48.0;
        super.setAffectS(21, 99999.0, 0.0, null);
        super.setAffectS(18, 99999.0, 0.0, null);
        super.disableAllPhysics();
    }

    public override function shouldSave(): Bool {
        return false;
    }

    public override function getCLID(): Int {
        return en.Deco.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.Deco.__eclids;
    }
}

// This file has been completely decompiled.
package en;

class CaltropRetiarus extends en.CaltropBase {
    public static var __eclids: Array<Int> = [31366, 34166, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.CaltropRetiarus);

    public function new(hero: en.Hero, cx: Int, cy: Int, dmg: Dynamic, thawDur: Float, thawVal: Int) {
        super(hero, cx, cy, dmg, thawDur, thawVal);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.CaltropRetiarus.__eclids;
    }

    public override function getCLID(): Int {
        return en.CaltropRetiarus.__clid;
    }
}

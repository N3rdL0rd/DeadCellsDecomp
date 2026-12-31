// This file has been completely decompiled.
package en;

class CaltropRetiarus extends en.CaltropBase {
    public static var __eclids: Array<Int> = [31366, 34166, 38538];

    public function new(hero: en.Hero, cx: Int, cy: Int, dmg: Dynamic, thawDur: Float, thawVal: Int) {
        super(hero, cx, cy, dmg, thawDur, thawVal);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.CaltropRetiarus.__eclids;
    }
}

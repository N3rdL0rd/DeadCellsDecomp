// This file has been completely decompiled.
package en;

class Caltrop extends en.CaltropBase {
    public static var __eclids: Array<Int> = [62480, 34166, 38538];

    @:s public var birth: Int;

    public function new(hero: en.Hero, cx: Int, cy: Int, dmg: Dynamic, thawDur: Float, thawVal: Int) {
        super(hero, cx, cy, dmg, thawDur, thawVal);
        this.birth = Std.int(pr.Game.ME.ftime);
        var all: Array<en.Caltrop> = pr.Level.inlineL41(this._level.entitiesByClass, 62480);
        var info: Rows.ItemRow2 = Data.item.byId.get("P_Caltrops");
        if (all.length > cast(info.props.count, Int)) {
            var oldest: en.Caltrop = this;
            for (cal in all) {
                if (oldest.birth > cal.birth) {
                    oldest = cal;
                }
            }
            oldest.destroy();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.Caltrop.__eclids;
    }
}

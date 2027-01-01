// This file has been completely decompiled.
package level.lore;

import level.LoreManager;
import level.Room;
import critter.Rat;

class CellMap1 extends LoreManager {
    public var _pile: tool.CPoint;

    public function new(l: pr.Level, r: Room) {
        super(l, r);
        new Rat(this.level, (this._pile == null ? (this._pile = this.getMarkerPoint("pile")) : this._pile).cx + Std.random(2) * (Std.random(2) * 2 - 1), (this._pile == null ? (this._pile = this.getMarkerPoint("pile")) : this._pile).cy);
        new Rat(this.level, (this._pile == null ? (this._pile = this.getMarkerPoint("pile")) : this._pile).cx + Std.random(2) * (Std.random(2) * 2 - 1), (this._pile == null ? (this._pile = this.getMarkerPoint("pile")) : this._pile).cy);
    }

    public var pile(get, never): tool.CPoint;
    public function get_pile(): tool.CPoint {
        if (this._pile == null) {
            var markerPoint: tool.CPoint = super.getMarkerPoint("pile");
            this._pile = markerPoint;
            return markerPoint;
        }
        return this._pile;
    }

    public override function postUpdate(dt: Float): Void {
        super.postUpdate(dt);
        if (!this.cd.hasSetS("smoke", 0.1, false)) {
            var fx: Fx = this.fx;
            fx.smellSmokeXY(((this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cx + 0.5) * 24.0 + Math.random() * 50.0 * (Std.random(2) * 2 - 1), ((this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cy + 1) * 24 - Math.random() * 50.0, 24.0 * (1.5 + Math.random() * 0.5), 9874783, cast -1);
        }
        if (!this.cd.hasSetS("flies", 0.06, false)) {
            var fx2: Fx = this.fx;
            fx2.flies(((this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cx + 0.5) * 24.0 + Math.random() * 25.0 * (Std.random(2) * 2 - 1), ((this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cy + 1) * 24 - (50.0 + Math.random() * 30.0), null, null);
        }
    }
}

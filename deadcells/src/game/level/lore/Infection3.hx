// This file has been completely decompiled.
package level.lore;

import level.LoreManager;
import level.Room;

class Infection3 extends LoreManager {
    public var _pt: tool.CPoint;

    public function new(l: pr.Level, r: Room) {
        super(l, r);
    }

    public var pt(get, never): tool.CPoint;
    public function get_pt(): tool.CPoint {
        if (this._pt == null) {
            var markerPoint: tool.CPoint = super.getMarkerPoint("massGrave");
            this._pt = markerPoint;
            return markerPoint;
        }
        return this._pt;
    }

    public override function postUpdate(dt: Float): Void {
        super.postUpdate(dt);
        var cd2: tool.Cooldown = this.cd;
        var value: Float = 0.03 * this.cd.baseFps;
        var flag: Bool;
        if (cd2.has("flies")) {
            flag = true;
        } else {
            cd2.setF("flies", value, false);
            flag = false;
        }
        if (!flag) {
            var fx: Fx = this.fx;
            fx.flies(((this._pt == null ? this._pt = super.getMarkerPoint("massGrave") : this._pt).cx + 0.5) * 24.0, ((this._pt == null ? this._pt = super.getMarkerPoint("massGrave") : this._pt).cy + 1) * 24 - 72.0, cast 72, 60.0);
        }
    }
}

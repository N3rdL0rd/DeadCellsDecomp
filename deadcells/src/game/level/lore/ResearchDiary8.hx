// This file has been completely decompiled.
package level.lore;

import level.LoreManager;
import level.Room;
class ResearchDiary8 extends LoreManager {
    public static var __clid: Int = hxbit.Serializer.registerClass(level.lore.ResearchDiary8);

    public var _pt: tool.CPoint;

    public function new(l: pr.Level, r: Room) {
        super(l, r);
    }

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
        if (!cd2._hasSetF(#if deadcells_windows 843055104 #else 849346560 #end, 0.03 * cd2.baseFps, false)) {
            var fx: Fx = this.level.fx;
            fx.flies(((this._pt == null ? this._pt = super.getMarkerPoint("massGrave") : this._pt).cx + 0.5) * 24.0, ((this._pt == null ? this._pt = super.getMarkerPoint("massGrave") : this._pt).cy + 1) * 24 - 72.0, 72, 60.0);
        }
    }

    public override function getCLID(): Int {
        return ResearchDiary8.__clid;
    }
}

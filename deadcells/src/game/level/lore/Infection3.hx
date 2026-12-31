// This file has been completely decompiled.
package level.lore;

import level.LoreManager;
import level.Room;

class Infection3 extends LoreManager {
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
        var value: Float = 0.03 * this.cd.baseFps;
        var flag: Bool;
        if (cd2.fastCheck.exists(#if deadcells_windows 843055104 #else 849346560 #end)) {
            flag = true;
        } else {
            var frames: Float = Math.ffloor(value * 1000.0) / 1000.0;
            var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(#if deadcells_windows 843055104 #else 849346560 #end);
            if (get2 == null || !(frames < get2.frames) || !false) {
                if (frames <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = frames;
                    } else {
                        var cdInst: tool.Cooldown.ToolCdInst;
                        cdInst = new tool.Cooldown.ToolCdInst(#if deadcells_windows 843055104 #else 849346560 #end, frames);
                        cd2.fastCheck.set(#if deadcells_windows 843055104 #else 849346560 #end, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            flag = false;
        }
        if (!flag) {
            var fx: Fx = this.get_fx();
            fx.flies(((this._pt == null ? this._pt = super.getMarkerPoint("massGrave") : this._pt).cx + 0.5) * 24.0, ((this._pt == null ? this._pt = super.getMarkerPoint("massGrave") : this._pt).cy + 1) * 24 - 72.0, cast 72, 60.0);
        }
    }
}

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
        if (cd2.has("flies")) {
            flag = true;
        } else {
            var frames: Float = Math.ffloor(value * 1000.0) / 1000.0;
            var toolCdInst: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(cd2.key("flies"));
            if (toolCdInst == null || !(frames < toolCdInst.frames) || !false) {
                if (frames <= 0.0 && toolCdInst != null) {
                    if (toolCdInst != null) {
                        cd2.cdList.remove(toolCdInst);
                        toolCdInst.frames = 0.0;
                        cd2.fastCheck.remove(toolCdInst.k);
                    }
                } else {
                    if (toolCdInst != null) {
                        toolCdInst.frames = frames;
                    } else {
                        var cdInst: tool.Cooldown.ToolCdInst;
                        cdInst = new tool.Cooldown.ToolCdInst(#if deadcells_windows 843055104 #else 849346560 #end, frames);
                        cd2.fastCheck.set(cd2.key("flies"), cdInst);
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

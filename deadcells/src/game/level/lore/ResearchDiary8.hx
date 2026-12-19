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
        var var24: Float = 0.03 * this.cd.baseFps;
        var var10: Bool;
        if (cd2.fastCheck.exists(#if deadcells_windows 843055104 #else 849346560 #end)) {
            var10 = true;
        } else {
            var var27: Float = Math.ffloor(var24 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(#if deadcells_windows 843055104 #else 849346560 #end);
            if (get2 == null || !(var27 < get2.frames) || !false) {
                if (var27 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var27;
                    } else {
                        var cdInst: tool.Cooldown.CdInst;
                        cdInst = new tool.Cooldown.CdInst(#if deadcells_windows 843055104 #else 849346560 #end, var27);
                        cd2.fastCheck.set(#if deadcells_windows 843055104 #else 849346560 #end, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var10 = false;
        }
        if (!var10) {
            var fx: Fx = this.get_fx();
            var var43: tool.CPoint;
            if (this._pt == null) {
                var43 = super.getMarkerPoint("massGrave");
                this._pt = var43;
            } else {
                var43 = this._pt;
            }
            var var49: Float = (var43.cx + 0.5) * 24.0;
            var var52: tool.CPoint;
            if (this._pt == null) {
                var52 = super.getMarkerPoint("massGrave");
                this._pt = var52;
            } else {
                var52 = this._pt;
            }
            fx.flies(var49, (var52.cy + 1) * 24 - 72.0, cast 72, 60.0);
        }
    }

    public override function getCLID(): Int {
        return ResearchDiary8.__clid;
    }
}

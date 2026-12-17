// This file has been completely decompiled.
package level.lore;

import level.LoreManager;
import level.Room;
import critter.Rat;
class CellMap1 extends LoreManager {
    public static var __clid: Int = hxbit.Serializer.registerClass(level.lore.CellMap1);

    public var _pile: tool.CPoint;

    public function new(l: pr.Level, r: Room) {
        var var12: tool.CPoint;
        var var22: tool.CPoint;
        var var28: tool.CPoint;
        var var42: tool.CPoint;
        super(l, r);
        var level2: pr.Level = this.level;
        if (this._pile == null) {
            var12 = super.getMarkerPoint("pile");
            this._pile = var12;
        } else {
            var12 = this._pile;
        }
        var var19: Int = var12.cx + Std.random(2) * (Std.random(2) * 2 - 1);
        if (this._pile == null) {
            var22 = super.getMarkerPoint("pile");
            this._pile = var22;
        } else {
            var22 = this._pile;
        }
        new Rat(level2, var19, var22.cy);
        var level3: pr.Level = this.level;
        if (this._pile == null) {
            var28 = super.getMarkerPoint("pile");
            this._pile = var28;
        } else {
            var28 = this._pile;
        }
        var var39: Int = var28.cx + Std.random(2) * (Std.random(2) * 2 - 1);
        if (this._pile == null) {
            var42 = super.getMarkerPoint("pile");
            this._pile = var42;
        } else {
            var42 = this._pile;
        }
        new Rat(level3, var39, var42.cy);
    }

    public function get_pile(): tool.CPoint {
        if (this._pile == null) {
            var markerPoint: tool.CPoint = super.getMarkerPoint("pile");
            this._pile = markerPoint;
            return markerPoint;
        }
        return this._pile;
    }

    public override function postUpdate(dt: Float): Void {
        var var10: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var var48: tool.CPoint;
        var var68: tool.CPoint;
        var var27: Bool;
        var cdInst2: tool.Cooldown.CdInst;
        var var121: tool.CPoint;
        var var142: tool.CPoint;
        super.postUpdate(dt);
        var cd2: tool.Cooldown = this.cd;
        var var29: Float = 0.1 * this.cd.baseFps;
        if (cd2.fastCheck.exists(417333248)) {
            var10 = true;
        } else {
            var var32: Float = Math.ffloor(var29 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(417333248);
            if (get2 == null || !(var32 < get2.frames) || !false) {
                if (var32 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var32;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(417333248, var32);
                        cd2.fastCheck.set(417333248, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var10 = false;
        }
        if (!var10) {
            var fx: Fx = this.get_fx();
            if (this._pile == null) {
                var48 = super.getMarkerPoint("pile");
                this._pile = var48;
            } else {
                var48 = this._pile;
            }
            var var65: Float = (var48.cx + 0.5) * 24.0 + Math.random() * 50.0 * (Std.random(2) * 2 - 1);
            if (this._pile == null) {
                var68 = super.getMarkerPoint("pile");
                this._pile = var68;
            } else {
                var68 = this._pile;
            }
            var var73: Int = (var68.cy + 1) * 24;
            var var76: Float = Math.random() * 50.0;
            fx.smellSmokeXY(var65, var73 - var76, 24.0 * (1.5 + Math.random() * 0.5), 9874783, cast -1);
        }
        var cd3: tool.Cooldown = this.cd;
        var var89: Float = 0.06 * this.cd.baseFps;
        if (cd3.fastCheck.exists(#if deadcells_windows 843055104 #else 849346560 #end)) {
            var27 = true;
        } else {
            var var97: Float = Math.ffloor(var89 * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(#if deadcells_windows 843055104 #else 849346560 #end);
            if (get3 == null || !(var97 < get3.frames) || !false) {
                if (var97 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var97;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(#if deadcells_windows 843055104 #else 849346560 #end, var97);
                        cd3.fastCheck.set(#if deadcells_windows 843055104 #else 849346560 #end, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
            var27 = false;
        }
        if (!var27) {
            var fx2: Fx = this.get_fx();
            if (this._pile == null) {
                var121 = super.getMarkerPoint("pile");
                this._pile = var121;
            } else {
                var121 = this._pile;
            }
            var var139: Float = (var121.cx + 0.5) * 24.0 + Math.random() * 25.0 * (Std.random(2) * 2 - 1);
            if (this._pile == null) {
                var142 = super.getMarkerPoint("pile");
                this._pile = var142;
            } else {
                var142 = this._pile;
            }
            var var147: Int = (var142.cy + 1) * 24;
            var var152: Float = Math.random() * 30.0;
            fx2.flies(var139, var147 - (50.0 + var152), null, null);
        }
    }

    public override function getCLID(): Int {
        return CellMap1.__clid;
    }
}

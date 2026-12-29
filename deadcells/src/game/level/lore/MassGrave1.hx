// This file has been completely decompiled.
package level.lore;

import level.LoreManager;
import level.Room;
import critter.Crow;
import critter.Rat;
class MassGrave1 extends LoreManager {
    public static var __clid: Int = hxbit.Serializer.registerClass(level.lore.MassGrave1);

    public var _pile: tool.CPoint;

    public function new(l: pr.Level, r: Room) {
        super(l, r);
        new Crow(this.level, (this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cx + Std.random(3) * (Std.random(2) * 2 - 1), (this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cy);
        new Crow(this.level, (this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cx + Std.random(3) * (Std.random(2) * 2 - 1), (this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cy);
        new Crow(this.level, (this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cx + Std.random(3) * (Std.random(2) * 2 - 1), (this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cy);
        new Crow(this.level, (this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cx + Std.random(3) * (Std.random(2) * 2 - 1), (this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cy);
        new Crow(this.level, (this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cx + Std.random(3) * (Std.random(2) * 2 - 1), (this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cy);
        new Crow(this.level, (this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cx + Std.random(3) * (Std.random(2) * 2 - 1), (this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cy);
        new Crow(this.level, (this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cx + Std.random(3) * (Std.random(2) * 2 - 1), (this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cy);
        new Crow(this.level, (this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cx + Std.random(3) * (Std.random(2) * 2 - 1), (this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cy);
        new Crow(this.level, (this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cx + Std.random(3) * (Std.random(2) * 2 - 1), (this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cy);
        new Crow(this.level, (this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cx + Std.random(3) * (Std.random(2) * 2 - 1), (this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cy);
        new Crow(this.level, (this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cx + Std.random(3) * (Std.random(2) * 2 - 1), (this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cy);
        new Crow(this.level, (this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cx + Std.random(3) * (Std.random(2) * 2 - 1), (this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cy);
        new Crow(this.level, (this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cx + Std.random(3) * (Std.random(2) * 2 - 1), (this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cy);
        new Crow(this.level, (this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cx + Std.random(3) * (Std.random(2) * 2 - 1), (this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cy);
        new Crow(this.level, (this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cx + Std.random(3) * (Std.random(2) * 2 - 1), (this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cy);
        new Rat(this.level, (this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cx + Std.random(3) * (Std.random(2) * 2 - 1), (this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cy);
        new Rat(this.level, (this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cx + Std.random(3) * (Std.random(2) * 2 - 1), (this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cy);
        new Rat(this.level, (this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cx + Std.random(3) * (Std.random(2) * 2 - 1), (this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cy);
        new Rat(this.level, (this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cx + Std.random(3) * (Std.random(2) * 2 - 1), (this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cy);
        new Rat(this.level, (this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cx + Std.random(3) * (Std.random(2) * 2 - 1), (this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cy);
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
        super.postUpdate(dt);
        if (!this.cd._hasSetS(417333248, 0.06, false)) {
            var fx: Fx = this.get_fx();
            fx.smellSmokeXY(((this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cx + 0.5) * 24.0 + Math.random() * 50.0 * (Std.random(2) * 2 - 1), ((this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cy + 1) * 24 - (24.0 * (3.0 + Math.random() * 3.0)), 24.0 * (1.5 + Math.random() * 0.5), 9874783, cast -1);
        }
        var cd3: tool.Cooldown = this.cd;
        var var94: Float = 0.03 * this.cd.baseFps;
        var var27: Bool;
        if (cd3.fastCheck.exists(#if deadcells_windows 843055104 #else 849346560 #end)) {
            var27 = true;
        } else {
            var var102: Float = Math.ffloor(var94 * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(#if deadcells_windows 843055104 #else 849346560 #end);
            if (get3 == null || !(var102 < get3.frames) || !false) {
                if (var102 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var102;
                    } else {
                        var cdInst2: tool.Cooldown.CdInst;
                        cdInst2 = new tool.Cooldown.CdInst(#if deadcells_windows 843055104 #else 849346560 #end, var102);
                        cd3.fastCheck.set(#if deadcells_windows 843055104 #else 849346560 #end, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
            var27 = false;
        }
        if (!var27) {
            var fx2: Fx = this.get_fx();
            fx2.flies(((this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cx + 0.5) * 24.0 + Math.random() * 45.0 * (Std.random(2) * 2 - 1), ((this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cy + 1) * 24 - (24.0 * (1.0 + Math.random() * 2.0)), null, null);
        }
    }

    public override function getCLID(): Int {
        return MassGrave1.__clid;
    }
}

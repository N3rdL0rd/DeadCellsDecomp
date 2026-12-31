// This file has been completely decompiled.
package level.lore;

import level.LoreManager;
import level.Room;
import critter.Crow;
import critter.Rat;

class MassGrave1 extends LoreManager {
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
        if (!this.cd.hasSetS("smoke", 0.06, false)) {
            var fx: Fx = this.get_fx();
            fx.smellSmokeXY(((this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cx + 0.5) * 24.0 + Math.random() * 50.0 * (Std.random(2) * 2 - 1), ((this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cy + 1) * 24 - (24.0 * (3.0 + Math.random() * 3.0)), 24.0 * (1.5 + Math.random() * 0.5), 9874783, cast -1);
        }
        var cd3: tool.Cooldown = this.cd;
        var value: Float = 0.03 * this.cd.baseFps;
        var flag: Bool;
        if (cd3.has("flies")) {
            flag = true;
        } else {
            var frames: Float = Math.ffloor(value * 1000.0) / 1000.0;
            var toolCdInst: tool.Cooldown.ToolCdInst = cd3.fastCheck.get(cd3.key("flies"));
            if (toolCdInst == null || !(frames < toolCdInst.frames) || !false) {
                if (frames <= 0.0 && toolCdInst != null) {
                    if (toolCdInst != null) {
                        cd3.cdList.remove(toolCdInst);
                        toolCdInst.frames = 0.0;
                        cd3.fastCheck.remove(toolCdInst.k);
                    }
                } else {
                    if (toolCdInst != null) {
                        toolCdInst.frames = frames;
                    } else {
                        var cdInst: tool.Cooldown.ToolCdInst;
                        cdInst = new tool.Cooldown.ToolCdInst(#if deadcells_windows 843055104 #else 849346560 #end, frames);
                        cd3.fastCheck.set(cd3.key("flies"), cdInst);
                        cd3.cdList.push(cdInst);
                    }
                }
            }
            flag = false;
        }
        if (!flag) {
            var fx2: Fx = this.get_fx();
            fx2.flies(((this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cx + 0.5) * 24.0 + Math.random() * 45.0 * (Std.random(2) * 2 - 1), ((this._pile == null ? this._pile = super.getMarkerPoint("pile") : this._pile).cy + 1) * 24 - (24.0 * (1.0 + Math.random() * 2.0)), null, null);
        }
    }
}

// This file has been completely decompiled.
package en.inter.elevator;

import ui.LightTip;
import libs.data.GetText;
import level.LevelAudio.Event;
class SimpleElevator extends en.inter.Elevator {
    public static var __clid: Int = hxbit.Serializer.registerClass(SimpleElevator);
    public static var __eclids: Array<Int> = [51935, 63654, 47977, 38538];

    public function new(lvl: pr.Level, x: Int, y: Int, w: Int, h: Int, initAtTop: Bool) {
        super(lvl, x, y, w, h, initAtTop);
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(GetText.inlineL113(Lang.t, "Utiliser", null), null, null);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        var var21: Int;
        if (this.cy == this.yTop) {
            var21 = this.yBottom;
        } else {
            var21 = this.yTop;
        }
        this.ty = (var21 + 1) * 24;
        this.moveDir = ((this.cy + this.yr) * 24.0 < this.ty ? 1 : -1);
        if ((this.cy + this.yr) * 24.0 != this.ty) {
            this._level.lAudio.playEventAt(this.sfxElevatorStart, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
            var playEventOn2: Event = this._level.lAudio.playEventOn(this.sfxElevatorLoop, this, null, null, null);
            playEventOn2.fadeInTime = 1.5;
            playEventOn2.holdWhile(this.isMoving, true, 0.0, null);
        }
    }

    public override function onDistantTrigger(trigger: en.Interactive, by: Entity): Void {
        super.onDistantTrigger(trigger, by);
        this.ty = (trigger.cy + 1) * 24;
        this.moveDir = ((this.cy + this.yr) * 24.0 < this.ty ? 1 : -1);
        if ((this.cy + this.yr) * 24.0 != this.ty) {
            this._level.lAudio.playEventAt(this.sfxElevatorStart, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
            var playEventOn2: Event = this._level.lAudio.playEventOn(this.sfxElevatorLoop, this, null, null, null);
            playEventOn2.fadeInTime = 1.5;
            playEventOn2.holdWhile(this.isMoving, true, 0.0, null);
        }
    }

    public override function getCLID(): Int {
        return SimpleElevator.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return SimpleElevator.__eclids;
    }
}

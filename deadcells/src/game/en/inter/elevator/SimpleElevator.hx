// This file has been completely decompiled.
package en.inter.elevator;

import ui.LightTip;
import libs.data.GetText;
import level.LevelAudio.Event;

class SimpleElevator extends en.inter.Elevator {
    @:generated public static var __eclids: Array<Int> = [51935, 63654, 47977, 38538];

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
        var yBottom: Int = (this.cy == this.yTop ? this.yBottom : this.yTop);
        this.ty = (yBottom + 1) * 24;
        this.moveDir = ((this.cy + this.yr) * 24.0 < this.ty ? 1 : -1);
        if ((this.cy + this.yr) * 24.0 != this.ty) {
            this._level.lAudio.playEventAt(this.sfxElevatorStart, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
            var playEventOn: Event = this._level.lAudio.playEventOn(this.sfxElevatorLoop, this, null, null, null);
            playEventOn.fadeInTime = 1.5;
            playEventOn.holdWhile(this.isMoving, true, (null : Null<(hxd.snd.Channel) -> Void>));
        }
    }

    public override function onDistantTrigger(trigger: en.Interactive, by: Entity): Void {
        super.onDistantTrigger(trigger, by);
        this.ty = (trigger.cy + 1) * 24;
        this.moveDir = ((this.cy + this.yr) * 24.0 < this.ty ? 1 : -1);
        if ((this.cy + this.yr) * 24.0 != this.ty) {
            this._level.lAudio.playEventAt(this.sfxElevatorStart, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
            var playEventOn: Event = this._level.lAudio.playEventOn(this.sfxElevatorLoop, this, null, null, null);
            playEventOn.fadeInTime = 1.5;
            playEventOn.holdWhile(this.isMoving, true, (null : Null<(hxd.snd.Channel) -> Void>));
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return SimpleElevator.__eclids;
    }
}

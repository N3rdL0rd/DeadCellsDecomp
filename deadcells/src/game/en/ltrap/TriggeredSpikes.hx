// This file has been completely decompiled.
package en.ltrap;

import level.LevelMap;

class TriggeredSpikes extends en.ltrap.Spikes {
    @:generated public static var __eclids: Array<Int> = [38199, 22462, 41441, 38538];

    @:s public var triggerId: String;

    public function new(l: pr.Level, x: Int, y: Int, ang: Float, spikeDirection: Int, natural: Null<Bool> = false, inGround: Null<Bool> = true, variant: String) {
        super(l, x, y, ang, spikeDirection, natural, inGround, variant);
        this.triggerId = null;
    }

    public override function goIn(instant: Bool): Void {
        super.goIn(instant);
        var ang: Float = this.ang;
        while (ang < -3.141592653589793) {
            ang += 6.283185307179586;
        }
        while (ang > 3.141592653589793) {
            ang -= 6.283185307179586;
        }
        var value: Float = 1.57;
        while (value < -3.141592653589793) {
            value += 6.283185307179586;
        }
        while (value > 3.141592653589793) {
            value -= 6.283185307179586;
        }
        var value2: Float = ang - value;
        while (value2 < -3.141592653589793) {
            value2 += 6.283185307179586;
        }
        while (value2 > 3.141592653589793) {
            value2 -= 6.283185307179586;
        }
        var flag: Bool;
        if (!(0.2 >= (value2 < 0.0 ? -value2 : value2))) {
            var ang2: Float = this.ang;
            while (ang2 < -3.141592653589793) {
                ang2 += 6.283185307179586;
            }
            while (ang2 > 3.141592653589793) {
                ang2 -= 6.283185307179586;
            }
            var value3: Float = 3.14;
            while (value3 < -3.141592653589793) {
                value3 += 6.283185307179586;
            }
            while (value3 > 3.141592653589793) {
                value3 -= 6.283185307179586;
            }
            var value4: Float = ang2 - value3;
            while (value4 < -3.141592653589793) {
                value4 += 6.283185307179586;
            }
            while (value4 > 3.141592653589793) {
                value4 -= 6.283185307179586;
            }
            flag = (value4 < 0.0 ? -value4 : value4) <= -1.57;
        } else {
            flag = true;
        }
        if (flag) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            levelMap.removeSpot(21, this.cx, this.cy);
            var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
            levelMap2.removeSpot(21, this.cx, this.cy + 1);
            var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
            levelMap3.removeSpot(21, this.cx, this.cy + 2);
        }
    }

    public override function goOut(instant: Bool, ignoreOnOut: Bool = false): Void {
        super.goOut(instant, ignoreOnOut);
        var ang: Float = this.ang;
        while (ang < -3.141592653589793) {
            ang += 6.283185307179586;
        }
        while (ang > 3.141592653589793) {
            ang -= 6.283185307179586;
        }
        var value: Float = 1.57;
        while (value < -3.141592653589793) {
            value += 6.283185307179586;
        }
        while (value > 3.141592653589793) {
            value -= 6.283185307179586;
        }
        var value2: Float = ang - value;
        while (value2 < -3.141592653589793) {
            value2 += 6.283185307179586;
        }
        while (value2 > 3.141592653589793) {
            value2 -= 6.283185307179586;
        }
        var flag: Bool;
        if (!(0.2 >= (value2 < 0.0 ? -value2 : value2))) {
            var ang2: Float = this.ang;
            while (ang2 < -3.141592653589793) {
                ang2 += 6.283185307179586;
            }
            while (ang2 > 3.141592653589793) {
                ang2 -= 6.283185307179586;
            }
            var value3: Float = 3.14;
            while (value3 < -3.141592653589793) {
                value3 += 6.283185307179586;
            }
            while (value3 > 3.141592653589793) {
                value3 -= 6.283185307179586;
            }
            var value4: Float = ang2 - value3;
            while (value4 < -3.141592653589793) {
                value4 += 6.283185307179586;
            }
            while (value4 > 3.141592653589793) {
                value4 -= 6.283185307179586;
            }
            flag = (value4 < 0.0 ? -value4 : value4) <= -1.57;
        } else {
            flag = true;
        }
        if (flag) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            levelMap.addSpot(21, this.cx, this.cy);
            var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
            levelMap2.addSpot(21, this.cx, this.cy + 1);
            var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
            levelMap3.addSpot(21, this.cx, this.cy + 2);
        }
    }

    public function toggle(instant: Bool, ignoreOnOut: Bool = false): Bool {
        if (this.inGround) {
            this.goOut(instant, ignoreOnOut);
            this._level.fx.triggerSpikes((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.ang + Math.PI / 2.0);
        } else {
            this.goIn(instant);
        }
        return this.inGround;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.TriggeredSpikes.__eclids;
    }
}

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
        var var5: Float = this.ang;
        while (var5 < -3.141592653589793) {
            var5 += 6.283185307179586;
        }
        while (var5 > 3.141592653589793) {
            var5 -= 6.283185307179586;
        }
        var var29: Float = 1.57;
        while (var29 < -3.141592653589793) {
            var29 += 6.283185307179586;
        }
        while (var29 > 3.141592653589793) {
            var29 -= 6.283185307179586;
        }
        var var35: Float = var5 - var29;
        while (var35 < -3.141592653589793) {
            var35 += 6.283185307179586;
        }
        while (var35 > 3.141592653589793) {
            var35 -= 6.283185307179586;
        }
        var var16: Bool;
        if (!(0.2 >= (var35 < 0.0 ? -var35 : var35))) {
            var var11: Float = this.ang;
            while (var11 < -3.141592653589793) {
                var11 += 6.283185307179586;
            }
            while (var11 > 3.141592653589793) {
                var11 -= 6.283185307179586;
            }
            var var50: Float = 3.14;
            while (var50 < -3.141592653589793) {
                var50 += 6.283185307179586;
            }
            while (var50 > 3.141592653589793) {
                var50 -= 6.283185307179586;
            }
            var var56: Float = var11 - var50;
            while (var56 < -3.141592653589793) {
                var56 += 6.283185307179586;
            }
            while (var56 > 3.141592653589793) {
                var56 -= 6.283185307179586;
            }
            var16 = (var56 < 0.0 ? -var56 : var56) <= -1.57;
        } else {
            var16 = true;
        }
        if (var16) {
            var var18: LevelMap = (this._level == null ? null : this._level.map);
            var18.removeSpot(21, this.cx, this.cy);
            var var66: LevelMap = (this._level == null ? null : this._level.map);
            var66.removeSpot(21, this.cx, this.cy + 1);
            var var73: LevelMap = (this._level == null ? null : this._level.map);
            var73.removeSpot(21, this.cx, this.cy + 2);
        }
    }

    public override function goOut(instant: Bool, ignoreOnOut: Bool = false): Void {
        super.goOut(instant, ignoreOnOut);
        var var8: Float = this.ang;
        while (var8 < -3.141592653589793) {
            var8 += 6.283185307179586;
        }
        while (var8 > 3.141592653589793) {
            var8 -= 6.283185307179586;
        }
        var var31: Float = 1.57;
        while (var31 < -3.141592653589793) {
            var31 += 6.283185307179586;
        }
        while (var31 > 3.141592653589793) {
            var31 -= 6.283185307179586;
        }
        var var37: Float = var8 - var31;
        while (var37 < -3.141592653589793) {
            var37 += 6.283185307179586;
        }
        while (var37 > 3.141592653589793) {
            var37 -= 6.283185307179586;
        }
        var var19: Bool;
        if (!(0.2 >= (var37 < 0.0 ? -var37 : var37))) {
            var var14: Float = this.ang;
            while (var14 < -3.141592653589793) {
                var14 += 6.283185307179586;
            }
            while (var14 > 3.141592653589793) {
                var14 -= 6.283185307179586;
            }
            var var52: Float = 3.14;
            while (var52 < -3.141592653589793) {
                var52 += 6.283185307179586;
            }
            while (var52 > 3.141592653589793) {
                var52 -= 6.283185307179586;
            }
            var var58: Float = var14 - var52;
            while (var58 < -3.141592653589793) {
                var58 += 6.283185307179586;
            }
            while (var58 > 3.141592653589793) {
                var58 -= 6.283185307179586;
            }
            var19 = (var58 < 0.0 ? -var58 : var58) <= -1.57;
        } else {
            var19 = true;
        }
        if (var19) {
            var var21: LevelMap = (this._level == null ? null : this._level.map);
            var21.addSpot(21, this.cx, this.cy);
            var var71: LevelMap = (this._level == null ? null : this._level.map);
            var71.addSpot(21, this.cx, this.cy + 1);
            var var80: LevelMap = (this._level == null ? null : this._level.map);
            var80.addSpot(21, this.cx, this.cy + 2);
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

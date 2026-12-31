// This file has been completely decompiled.
package en.deco;
class FireAreaEmitter extends en.Deco {
    public static var __eclids: Array<Int> = [22709, 56110, 38538];

    @:s public var width: Int;
    @:s public var blue: Bool;

    public function new(lvl: pr.Level, cx: Int, cy: Int, w: Int, blueFire: Bool) {
        super(lvl, cx, cy);
        this.width = w;
        this.blue = blueFire;
    }

    public override function shouldSave(): Bool {
        return true;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.updateFire();
    }

    public function updateFire(): Void {
        if (this.cd._hasSetF(423624704, 0.09 * this.cd.baseFps, false)) {
            return;
        }
        var width: Int = this.width;
        for (x in 0...width) {
            var posX: Int;
            posX = (this.cx + x) * 24;
            this.doFireTick(posX, (this.cy + this.yr) * 24.0, x);
        }
    }

    public function doFireTick(posX: Float, posY: Float, i: Int): Void {
        this._level.fx.aoeFire(posX, posY, this.blue);
        var cd2: tool.Cooldown = this.cd;
        var n: Int = 922746880 | (i & 2097151);
        var value: Float = (0.2 + Math.random() * 0.2) * cd2.baseFps;
        var flag: Bool;
        if (cd2.fastCheck.exists(n)) {
            flag = true;
        } else {
            cd2._setF(n, value, false);
            flag = false;
        }
        if (!flag) {
            var color: Int = (this.blue ? 7809494 : 14823709);
            FlashLight.create(this._level, posX, posY - 12.0 - Math.random() * 20.0, color, 70.0 + Math.random() * 30.0, 1.5 + Math.random() * 0.5, 0.6 + Math.random() * 0.4, null);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.FireAreaEmitter.__eclids;
    }
}

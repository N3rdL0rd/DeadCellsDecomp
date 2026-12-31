// This file has been completely decompiled.
package en.inter.exit;

import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class JumpDoor extends en.inter.Exit {
    @:generated public static var __eclids: Array<Int> = [12689, 52268, 47977, 38538];

    public var fxLockFactor: Float;
    @:s public var lockFactor: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, destLevel: String) {
        super(lvl, x, y, destLevel, null, null);
        this.fxLockFactor = this.lockFactor = 0.0;
        this.hei = 120.0;
    }

    public override function close(delayMs: Int = 600, offsetMs: Int = 0): Void {
        this.lockFactor = 1.0;
        var _tween = this.tw.create_(function():Dynamic { return this.fxLockFactor; },
            function(value:Dynamic):Void { this.fxLockFactor = cast(value, Float); },
            null, this.lockFactor, TType.TElasticEnd, delayMs);
        _tween.delayMs(offsetMs);
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.fxLockFactor = this.lockFactor;
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
    }

    public override function preUpdate(): Void {
        super.preUpdate();
        if (this.destColor != null) {
            this._level.fx.exitDust((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast(this.destColor, Int));
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.exit.JumpDoor.__eclids;
    }
}

// This file has been completely decompiled.
package en.deco.paintings;

import libs.heaps.slib.AnimManager;

class RandomLoopPainting extends en.deco.paintings.AnimatedPaintingBase {
    @:generated public static var __eclids: Array<Int> = [46756, 19924, 56110, 38538];

    @:s public var minDelayS: Float;
    @:s public var maxDelayS: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, _group: String, _minDelayS: Float, _maxDelayS: Float, _speed: Float, _hasNorm: Bool = false) {
        super(lvl, x, y, _group, _speed, _hasNorm);
        this.minDelayS = _minDelayS;
        this.maxDelayS = _maxDelayS;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.randomAnimCheck();
    }

    public function randomAnimCheck(): Void {
        if (this.cd.fastCheck.exists(828375040)) {
            return;
        }
        this.spr.get_anim().play(this.group, null, null).onEnd(() -> this.spr.setFrame(0));
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = this.speed;
        }
        var minDelayS2: Float = this.minDelayS;
        var var39: Float = this.maxDelayS - minDelayS2;
        var var22: Float = (null == null ? Math.random() : (null : () -> Dynamic)());
        var delay: Float = minDelayS2 + var39 * var22;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(828375040, delay * this.cd.baseFps, false);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.paintings.RandomLoopPainting.__eclids;
    }
}

// This file has been completely decompiled.
package en.deco.paintings;

import libs.heaps.slib.AnimManager;

class LoopPainting extends en.deco.paintings.AnimatedPaintingBase {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.deco.paintings.LoopPainting);
    public static var __eclids: Array<Int> = [33972, 19924, 56110, 38538];

    public function new(lvl: pr.Level, x: Int, y: Int, _group: String, _speed: Float, _hasNorm: Bool = false) {
        super(lvl, x, y, _group, _speed, _hasNorm);
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.spr.get_anim().play(this.group, null, null).loop(null);
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = this.speed;
        }
    }

    public override function getCLID(): Int {
        return en.deco.paintings.LoopPainting.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.paintings.LoopPainting.__eclids;
    }
}

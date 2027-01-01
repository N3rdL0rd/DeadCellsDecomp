// This file has been completely decompiled.
package tool.mv;

class MobWalk extends tool.mv.MvWalk {
    public var mob: en.Mob;
    public var reverseWalk: Bool = false;

    public function new(mob: en.Mob) {
        super(mob);
        this.mob = mob;
    }

    public override function getJumpSpeed(): Float {
        return super.getJumpSpeed() * this.mob.getMoveSpeedMul();
    }

    public override function getWalkSpeed(): Float {
        var path: tool.Path = this.path;
        var dx: Float = path.data[(path.offset : Int) % (path.data.length : Int)].cx - this.mob.cx;
        var value2: Float;
        var n: Int;
        if (this.mob.setDirDelayed((dx > 0.0 ? 1 : (dx < 0.0 ? -1 : 0)))) {
            value2 = Const.value0("MobMoveSpeed") * this.mob.getMoveSpeedMul();
            n = (this.reverseWalk ? -1 : 1);
        } else {
            return 0.0;
        }
        return value2 * n;
    }

    public override function canWalk(): Bool {
        if (!this.mob.aiLocked()) {
            return super.canWalk();
        }
        return false;
    }

    public override function onStep(): Void {
        this.mob.onHorizontalStep();
    }
}

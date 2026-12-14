// This file has been completely decompiled.
package tool.mv;

class MobWalk extends tool.mv.MvWalk {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.mv.MobWalk);

    public var mob: en.Mob;
    public var reverseWalk: Bool;

    public function new(mob: en.Mob) {
        this.reverseWalk = false;
        super(mob);
        this.mob = mob;
    }

    public override function getJumpSpeed(): Float {
        return super.getJumpSpeed() * this.mob.getMoveSpeedMul();
    }

    public override function getWalkSpeed(): Float {
        var var24: Float;
        var var26: Int;
        var path2: tool.Path = this.path;
        var var10: Float = path2.data[(path2.offset : Int) % (path2.data.length : Int)].cx - this.mob.cx;
        if (this.mob.setDirDelayed((var10 > 0.0 ? 1 : (var10 < 0.0 ? -1 : 0)))) {
            var24 = 0.07 * this.mob.getMoveSpeedMul();
            var26 = (this.reverseWalk ? -1 : 1);
        } else {
            return 0.0;
        }
        return var24 * var26;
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

    public override function getCLID(): Int {
        return tool.mv.MobWalk.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.reverseWalk = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }
}

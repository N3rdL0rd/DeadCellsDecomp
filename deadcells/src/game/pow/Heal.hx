// This file has been completely decompiled.
package pow;

import Power;

class Heal extends Power {
    @:s public var remain: Int;
    @:s public var hps: Float;
    @:s public var tick: Float;

    public function new(owner: Entity, totalHeal: Int, durationS: Null<Float> = 1.0, tick: Null<Float> = 0.1) {
        super(owner, null);
        this.tick = cast(tick, Float);
        if (Std.is(owner, en.Hero) && (cast owner : en.Hero).inventory.hasItem("P_Health")) {
            totalHeal = 0;
        }
        this.hps = totalHeal / cast(durationS, Float);
        this.remain = totalHeal;
        super.setDurationS(99.0);
        owner.customStatuses.remove("affectHeal");
        owner.refreshIcons();
        owner.customStatuses.push("affectHeal");
        owner.refreshIcons();
    }

    public override function shouldChangeLevelWithHero(): Bool {
        return true;
    }

    public override function onEnd(): Void {
        super.onEnd();
        var owner2: Entity = this.owner;
        owner2.customStatuses.remove("affectHeal");
        owner2.refreshIcons();
        this.onFinish();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var cd2: tool.Cooldown = this.cd;
        var var22: Float = this.tick * this.cd.baseFps;
        var var9: Bool;
        if (cd2.fastCheck.exists(1463812096)) {
            var9 = true;
        } else {
            cd2._setF(1463812096, var22, false);
            var9 = false;
        }
        if (!var9) {
            var var43: Float = this.hps * this.tick;
            var var16: Int;
            if (var43 > 0.0) {
                var var47: Int;
                var47 = Std.int(var43 + 0.5);
                var16 = (var47 < var43 ? var47 + 1 : var47);
            } else {
                if (var43 < 0.0) {
                    var var52: Int;
                    var52 = Std.int(var43 - 0.5);
                    var16 = (var52 < var43 ? var52 + 1 : var52);
                } else {
                    var16 = 0;
                }
            }
            var remain2: Int = this.remain;
            var v: Int = (var16 < remain2 ? var16 : remain2);
            this.owner.heal(v);
            this.remain -= v;
            if (this.remain <= 0 && !this.destroyed) {
                this.destroyed = true;
                if (!this.owner.destroyed && this.owner._level != null) {
                    this.onEnd();
                }
            }
        }
    }

    public dynamic function onFinish(): Void {
    }
}

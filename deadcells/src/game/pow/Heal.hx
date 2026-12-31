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
        var owner: Entity = this.owner;
        owner.customStatuses.remove("affectHeal");
        owner.refreshIcons();
        this.onFinish();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var cd2: tool.Cooldown = this.cd;
        var value: Float = this.tick * this.cd.baseFps;
        var flag: Bool;
        if (cd2.fastCheck.exists(1463812096)) {
            flag = true;
        } else {
            cd2._setF(1463812096, value, false);
            flag = false;
        }
        if (!flag) {
            var value2: Float = this.hps * this.tick;
            var n: Int;
            if (value2 > 0.0) {
                var n2: Int;
                n2 = Std.int(value2 + 0.5);
                n = (n2 < value2 ? n2 + 1 : n2);
            } else {
                if (value2 < 0.0) {
                    var n3: Int;
                    n3 = Std.int(value2 - 0.5);
                    n = (n3 < value2 ? n3 + 1 : n3);
                } else {
                    n = 0;
                }
            }
            var remain: Int = this.remain;
            var v: Int = (n < remain ? n : remain);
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

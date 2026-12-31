// This file has been completely decompiled.
package tool.mv;
class MobWalkBounce extends tool.mv.MobWalk {
    public var inf: Rows.MobSkillRow;
    public var sfxJump: hxd.res.Sound;

    public function new(mob: en.Mob) {
        super(mob);
        this.inf = mob.getOldSkillInfos("walkBounce");
        this.sfxJump = hxd.Res.load(this.inf.sfxRelease).toSound();
    }

    public override function updateWalk(): Void {
        var value: Float = this.t.cx - this.parent.cx;
        if ((value < 0.0 ? -value : value) < cast(this.inf.props.distance, Float)) {
            super.updateWalk();
        } else {
            if (!this.parent.cd.has("stepIdle") && !this.parent.cd.fastCheck.exists(-1537212416)) {
                var parentCd: tool.Cooldown;
                parentCd = this.parent.cd;
                parentCd._setF(-1537212416, (15 + Std.random(3)), false);
                super.onStep();
                if (this.parent.cx < this.t.cx || this.t.cx < this.parent.cx) {
                    var value2: Float;
                    value2 = this.t.cx - this.parent.cx;
                    var dir: Int;
                    dir = (value2 > 0.0 ? 1 : (value2 < 0.0 ? -1 : 0));
                    var offsetCx: Float;
                    offsetCx = cast(this.inf.props.distance, Float) * dir;
                    var targetCx: Float;
                    targetCx = this.parent.cx + offsetCx;
                    var parentCd2: tool.Cooldown;
                    parentCd2 = this.parent.cd;
                    parentCd2.setF("walkBouncePrepare", cast(this.inf.props.delay, Float) * this.parent.cd.baseFps, false);
                    var parentCd3: tool.Cooldown;
                    parentCd3 = this.parent.cd;
                    parentCd3.setF("walkBounceJumping", 99999.0 * this.parent.cd.baseFps, false);
                    this.parent.delayer.addS(null, () -> {
        this.hJumpTo(targetCx * 24.0, cast(this.inf.props.height, Float), cast(this.inf.props.speed, Float));
        var parent2: Entity = this.parent;
        var parent3: Entity = this.parent;
        pr.Game.ME.curLevel.lAudio.playEventAt(this.sfxJump, (parent2.cx + parent2.xr) * 24.0, (parent3.cy + parent3.yr) * 24.0 - parent3.hei * 0.5, 1.0, null, null);
        return;
    }, cast(this.inf.props.delay, Float));
                }
            }
        }
    }

    public override function cancelJump(): Void {
        super.cancelJump();
        var parentCd: tool.Cooldown = this.parent.cd;
        parentCd.unset("walkBounceJumping");
    }
}

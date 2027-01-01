// This file has been completely decompiled.
package tool.skill.mobSkill;

import libs.heaps.slib.AnimManager;

class JumpBack extends tool.skill.OldMobSkill {
    public function new(id: String, from: en.Mob) {
        super(id, from);
    }

    public override function initWithInfo(inf: Data.Mob_skill): Void {
        super.initWithInfo(inf);
        super.addSurroundingCircle(inf.radius);
    }

    public override dynamic function dynOnExecute(ratio: Float): Void {
        if (this.infos.execAnim != null) {
            this.owner.spr.get_anim().play(this.infos.execAnim, null, null).setSpeed(cast(this.infos.execAnimSpd, Float));
        }
        (cast this.owner : en.Mob).get_mvWalk().hJump(-this.owner.dir * cast(this.infos.props.distance, Float), 0.5, cast(this.infos.props.speed, Float), false);
        pr.Game.ME.curLevel.fx.landSmoke(this.owner.getFootX(), this.owner.getFootY(), null);
        super.playReleaseSfx(null, null);
    }
}

// This file has been completely decompiled.
package tool.skill.mobSkill;

import libs.heaps.slib.AnimManager;

class JumpBack extends tool.skill.OldMobSkill {
    public function new(id: String, from: en.Mob) {
        super(id, from);
    }

    public override function initWithInfo(inf: Rows.MobSkillRow): Void {
        super.initWithInfo(inf);
        super.addSurroundingCircle(inf.radius);
    }

    public override dynamic function dynOnExecute(ratio: Float): Void {
        if (this.infos.execAnim != null) {
            var play2: AnimManager = this.owner.spr.get_anim().play(this.infos.execAnim, null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = cast(this.infos.execAnimSpd, Float);
            }
        }
        (cast this.owner : en.Mob).get_mvWalk().hJump(-this.owner.dir * cast(this.infos.props.distance, Float), 0.5, cast(this.infos.props.speed, Float), false);
        var owner3: Entity = this.owner;
        var owner2: Entity = this.owner;
        pr.Game.ME.curLevel.fx.landSmoke((owner3.cx + owner3.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0, null);
        super.playReleaseSfx(null, null);
    }
}

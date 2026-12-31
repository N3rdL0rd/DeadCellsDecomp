// This file has been completely decompiled.
package tool.skill.mobSkill;

import libs.heaps.slib.AnimManager;

class Melee extends tool.skill.OldMobSkill {
    public var fxAnim: String;

    public function new(id: String, from: en.Mob) {
        this.fxAnim = "trackerAtkFx/fxTrackerAtk";
        super(id, from);
    }

    public override function initWithInfo(inf: Rows.MobSkillRow): Void {
        super.initWithInfo(inf);
        super.addFrontCircle(inf.radius, false, null);
    }

    public override function onTouchEntity(e: Entity): Void {
        tool.atk.AttackUtils.createFromMobAndHit(this.owner, this.infos.power, null, e);
    }

    public override dynamic function dynOnChargeStart(): Void {
        var loop: AnimManager = this.owner.spr.get_anim().play(this.infos.chargeAnim, null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = cast(this.infos.chargeAnimSpd, Float);
        }
        super.playChargeSfx(null, null);
    }

    public override dynamic function dynOnAttackAnim(): Void {
        var play: AnimManager = this.owner.spr.get_anim().play(this.infos.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(this.infos.execAnimSpd, Float);
        }
        super.playReleaseSfx(null, null);
    }

    public override dynamic function dynOnChargeComplete(): Void {
        if (this.fxAnim != null) {
            var owner2: Entity = this.owner;
            var owner3: Entity = this.owner;
            pr.Game.ME.curLevel.fx.playEnmAnim(this.fxAnim, (owner2.cx + owner2.xr) * 24.0, (owner3.cy + owner3.yr) * 24.0, this.owner.dir, null, null, null);
        }
    }
}

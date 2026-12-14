// This file has been completely decompiled.
package tool.skill.mobSkill;

import libs.heaps.slib.AnimManager;

class JumpBack extends tool.skill.OldMobSkill {
    public function new(id: String, from: en.Mob) {
        super(id, from);
    }

    public override function initWithInfo(inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }): Void {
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
        super.playReleaseSfx(null, null, false, 0.0, null);
    }
}

// This file has been completely decompiled.
package tool.skill.mobSkill;

import libs.heaps.slib.AnimManager;

class Melee extends tool.skill.OldMobSkill {
    public var fxAnim: String;

    public function new(id: String, from: en.Mob) {
        this.fxAnim = "trackerAtkFx/fxTrackerAtk";
        super(id, from);
    }

    public override function initWithInfo(inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }): Void {
        super.initWithInfo(inf);
        super.addFrontCircle(inf.radius, false, null);
    }

    public override function onTouchEntity(e: Entity): Void {
        tool.atk.AttackUtils.createFromMobAndHit(this.owner, this.infos.power, null, e);
    }

    public override dynamic function dynOnChargeComplete(): Void {
        if (this.fxAnim != null) {
            var owner2: Entity = this.owner;
            var owner3: Entity = this.owner;
            pr.Game.ME.curLevel.fx.playEnmAnim(this.fxAnim, (owner2.cx + owner2.xr) * 24.0, (owner3.cy + owner3.yr) * 24.0, this.owner.dir, null, null, null);
        }
    }

    public override dynamic function dynOnAttackAnim(): Void {
        var play2: AnimManager = this.owner.spr.get_anim().play(this.infos.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(this.infos.execAnimSpd, Float);
        }
        super.playReleaseSfx(null, null, false, 0.0, null);
    }

    public override dynamic function dynOnChargeStart(): Void {
        var loop2: AnimManager = this.owner.spr.get_anim().play(this.infos.chargeAnim, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = cast(this.infos.chargeAnimSpd, Float);
        }
        super.playChargeSfx(null, null, false, 0.0, null);
    }
}

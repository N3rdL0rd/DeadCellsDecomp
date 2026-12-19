// This file has been completely decompiled.
package tool.mv;
class MobWalkBounce extends tool.mv.MobWalk {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.mv.MobWalkBounce);

    public var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var sfxJump: hxd.res.Sound;

    public function new(mob: en.Mob) {
        super(mob);
        this.inf = mob.getOldSkillInfos("walkBounce");
        this.sfxJump = hxd.Res.load(this.inf.sfxRelease).toSound();
    }

    public override function updateWalk(): Void {
        var var6: Float = this.t.cx - this.parent.cx;
        if ((var6 < 0.0 ? -var6 : var6) < cast(this.inf.props.distance, Float)) {
            super.updateWalk();
        } else {
            if (!this.parent.cd.fastCheck.exists(1686110208) && !this.parent.cd.fastCheck.exists(-1537212416)) {
                var parentCd: tool.Cooldown;
                parentCd = this.parent.cd;
                parentCd._setF(-1537212416, (15 + Std.random(3)), false);
                super.onStep();
                if (this.parent.cx < this.t.cx || this.t.cx < this.parent.cx) {
                    var var76: Float;
                    var76 = this.t.cx - this.parent.cx;
                    var dir: Int;
                    dir = (var76 > 0.0 ? 1 : (var76 < 0.0 ? -1 : 0));
                    var offsetCx: Float;
                    offsetCx = cast(this.inf.props.distance, Float) * dir;
                    var targetCx: Float;
                    targetCx = this.parent.cx + offsetCx;
                    var parentCd2: tool.Cooldown;
                    parentCd2 = this.parent.cd;
                    parentCd2._setF(1736441856, cast(this.inf.props.delay, Float) * this.parent.cd.baseFps, false);
                    var parentCd3: tool.Cooldown;
                    parentCd3 = this.parent.cd;
                    parentCd3._setF(715128832, 99999.0 * this.parent.cd.baseFps, false);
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
        parentCd._unsetK(715128832);
    }

    public override function getCLID(): Int {
        return tool.mv.MobWalkBounce.__clid;
    }
}

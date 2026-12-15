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
        var parentCd: tool.Cooldown;
        var var47: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var76: Float;
        var dir: Int;
        var offsetCx: Float;
        var targetCx: Float;
        var parentCd2: tool.Cooldown;
        var var97: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var parentCd3: tool.Cooldown;
        var var128: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var var6: Float = this.t.cx - this.parent.cx;
        if ((var6 < 0.0 ? -var6 : var6) < cast(this.inf.props.distance, Float)) {
            super.updateWalk();
        } else {
            if (!this.parent.cd.fastCheck.exists(1686110208) && !this.parent.cd.fastCheck.exists(-1537212416)) {
                parentCd = this.parent.cd;
                var47 = Math.ffloor((15 + Std.random(3)) * 1000.0) / 1000.0;
                get2 = parentCd.fastCheck.get(-1537212416);
                if (get2 == null || !(var47 < get2.frames) || !false) {
                    if (var47 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            parentCd.cdList.remove(get2);
                            get2.frames = 0.0;
                            parentCd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var47;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(-1537212416, var47);
                            parentCd.fastCheck.set(-1537212416, cdInst);
                            parentCd.cdList.push(cdInst);
                        }
                    }
                }
                super.onStep();
                if (this.parent.cx < this.t.cx || this.t.cx < this.parent.cx) {
                    var76 = this.t.cx - this.parent.cx;
                    dir = (var76 > 0.0 ? 1 : (var76 < 0.0 ? -1 : 0));
                    offsetCx = cast(this.inf.props.distance, Float) * dir;
                    targetCx = this.parent.cx + offsetCx;
                    parentCd2 = this.parent.cd;
                    var97 = Math.ffloor(cast(this.inf.props.delay, Float) * this.parent.cd.baseFps * 1000.0) / 1000.0;
                    get3 = parentCd2.fastCheck.get(1736441856);
                    if (get3 == null || !(var97 < get3.frames) || !false) {
                        if (var97 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                parentCd2.cdList.remove(get3);
                                get3.frames = 0.0;
                                parentCd2.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var97;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(1736441856, var97);
                                parentCd2.fastCheck.set(1736441856, cdInst2);
                                parentCd2.cdList.push(cdInst2);
                            }
                        }
                    }
                    parentCd3 = this.parent.cd;
                    var128 = Math.ffloor(99999.0 * this.parent.cd.baseFps * 1000.0) / 1000.0;
                    get4 = parentCd3.fastCheck.get(715128832);
                    if (get4 == null || !(var128 < get4.frames) || !false) {
                        if (var128 <= 0.0 && get4 != null) {
                            if (get4 != null) {
                                parentCd3.cdList.remove(get4);
                                get4.frames = 0.0;
                                parentCd3.fastCheck.remove(get4.k);
                            }
                        } else {
                            if (get4 != null) {
                                get4.frames = var128;
                            } else {
                                cdInst3 = new tool.Cooldown.CdInst(715128832, var128);
                                parentCd3.fastCheck.set(715128832, cdInst3);
                                parentCd3.cdList.push(cdInst3);
                            }
                        }
                    }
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
        var get2: tool.Cooldown.CdInst = parentCd.fastCheck.get(715128832);
        if (get2 != null) {
            parentCd.cdList.remove(get2);
            get2.frames = 0.0;
            parentCd.fastCheck.remove(get2.k);
        }
    }

    public override function getCLID(): Int {
        return tool.mv.MobWalkBounce.__clid;
    }
}

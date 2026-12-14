// This file has been completely decompiled.
package tool.skill.mobSkill.jinx;

import libs.Cooldown;
import libs.Cooldown.CdInst;
class CursingSkill extends tool.skill.MobSkill {
    public function new(id: String, ownerMob: en.Mob, autoGetInf: Bool = true) {
        super(id, ownerMob, autoGetInf);
    }

    public override function tryHitEntities(skillArea: tool.skill.SkillArea, targets: Array<Dynamic>, triggerOnHitEvent: Bool = true): Void {
        var cd2: Cooldown;
        var var21: Bool;
        var var50: Float;
        var var26: CdInst;
        var var70: CdInst;
        var var82: Bool;
        var hero: en.Hero;
        var var96: Int;
        var var97: Int;
        super.tryHitEntities(skillArea, cast targets, triggerOnHitEvent);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this.owner, 0, null);
        for (target in (cast targets : Array<Entity>)) {
            if (Std.is(target, en.Hero)) {
                cd2 = this.cd;
                if (cd2.fastCheck.exists(222298112)) {
                    var21 = true;
                } else {
                    var50 = Math.ffloor(1.0 * 1000.0) / 1000.0;
                    var26 = cd2._getCdObject(222298112);
                    if (var26 == null || var50 >= var26.frames || !false) {
                        if (var50 <= 0.0) {
                            if (var26 != null) {
                                cd2.cdList.remove(var26);
                                var26.frames = 0.0;
                                var26.cb = null;
                                cd2.fastCheck.remove(var26.k);
                            }
                        } else {
                            cd2.fastCheck.set(222298112, true);
                            if (var26 != null) {
                                var26.frames = var50;
                            } else {
                                cd2.cdList.push(new CdInst(222298112, var50));
                            }
                        }
                        if (null != null) {
                            if (var50 <= 0.0) {
                                (null : () -> Dynamic)();
                            } else {
                                var70 = cd2._getCdObject(222298112);
                                if (var70 == null) {
                                    throw 'cannot bind onComplete(${222298112}): cooldown ${222298112} isn\'t running';
                                }
                                var70.cb = null;
                            }
                        }
                    }
                    var21 = false;
                }
                var82 = !var21;
            } else {
                var82 = false;
            }
            if (var82) {
                hero = (cast target : en.Hero);
                if (hero.curseCounter >= cast(this.infos.props.max, Int)) {
                    atk.overrideBaseDamage(99999);
                }
                tool.atk.AttackUtils.hit(atk, target);
                if (atk.hitResult != HitResult.Miss && atk.hitResult != HitResult.Block) {
                    (cast target : en.Hero).curse(cast(this.infos.props.count, Int), null, true);
                    var96 = -1;
                    var97 = -1;
                    for (var17 in this.hitEntities) {
                        var97++;
                        if (var17 == target) {
                            var96 = var97;
                            break;
                        }
                    }
                    if (var96 < 0) {
                        this.hitEntities.push(target);
                    }
                }
                if (!this.hasHit && triggerOnHitEvent) {
                    this.hasHit = true;
                    skillArea.hasHit = true;
                    super.onHit();
                }
                break;
            }
        }
    }
}

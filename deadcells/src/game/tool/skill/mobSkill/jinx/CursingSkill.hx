// This file has been completely decompiled.
package tool.skill.mobSkill.jinx;

import libs.Cooldown;
import libs.Cooldown.CdInst;

class CursingSkill extends tool.skill.MobSkill {
    public function new(id: String, ownerMob: en.Mob, autoGetInf: Bool = true) {
        super(id, ownerMob, autoGetInf);
    }

    public override function tryHitEntities(skillArea: tool.skill.SkillArea, targets: Array<Entity>, triggerOnHitEvent: Bool = true): Void {
        super.tryHitEntities(skillArea, targets, triggerOnHitEvent);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this.owner, 0, null);
        for (target in targets) {
            var hit: Bool;
            if (Std.is(target, en.Hero)) {
                var cd2: Cooldown = this.cd;
                var var21: Bool;
                if (cd2.fastCheck.exists(222298112)) {
                    var21 = true;
                } else {
                    cd2._setCd(222298112, 1.0, false, null);
                    var21 = false;
                }
                var21 = !var21;
                hit = var21;
            } else {
                hit = false;
            }
            if (hit) {
                var hero: en.Hero = cast target;
                if (hero.curseCounter >= cast(this.infos.props.max, Int)) {
                    atk.overrideBaseDamage(99999);
                }
                tool.atk.AttackUtils.hit(atk, target);
                if (atk.hitResult != HitResult.Miss && atk.hitResult != HitResult.Block) {
                    (cast target : en.Hero).curse(cast(this.infos.props.count, Int), null, true);
                    var var96 = -1;
                    var var97 = -1;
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

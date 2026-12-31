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
                var flag: Bool;
                if (cd2.fastCheck.exists(222298112)) {
                    flag = true;
                } else {
                    cd2._setCd(222298112, 1.0, false, null);
                    flag = false;
                }
                flag = !flag;
                hit = flag;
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
                    var value = -1;
                    var value2 = -1;
                    for (hitEntity in this.hitEntities) {
                        value2++;
                        if (hitEntity == target) {
                            value = value2;
                            break;
                        }
                    }
                    if (value < 0) {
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

// This file has been completely decompiled.
package tool.weap;

import level.Platform;
import libs.heaps.slib.AnimManager;

class SkulBone extends tool.Cooldown.Weapon {
    public var secondAttackHit: Bool;
    public var curWhirlwindAttackCounter: Int;
    public var whirlwindDelayBetweenAttacks: Float;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.whirlwindDelayBetweenAttacks = 0.0;
        this.curWhirlwindAttackCounter = 0;
        this.secondAttackHit = false;
        super(o, i);
    }

    public override function initSkill(idx: Int, chainInf: Rows.StrikeRow, s: tool.Weapon.WeaponSkill): Void {
        super.initSkill(idx, chainInf, s);
        if (idx == this.wInfos.strikeChain.length - 1) {
            s.dynOnChargeStart = () -> {
        var play: AnimManager = this.owner.spr.get_anim().play(chainInf.props.altAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = 0.5;
        }
        play.stopOnLastFrame();
        this.launchWhirlwindAttack();
        return;
    };
            s.dynOnCharging = this.updateWhirlwindAttack;
            var fn: (Void -> Int) = function(): Int {
        var curSkill: tool.Weapon.WeaponSkill = this.get_curSkill();
        curSkill.chargeMaxF = curSkill.secToFrames(this.get_curSkillInf().charge);
        this.stopCritFeedback();
        this.owner.spr.get_anim().stopWithStateAnims();
        return this.set_cycle(0);
    };
            var fn2: (Void -> Void);
            fn2 = fn;
            s.dynOnChargeComplete = fn2;
            s.dynOnAttackAnim = function(): Void {
            };
            s.dynOnExecute = function(r: Float): Void {
            };
            var fn3: ((Float) -> Int) = function(r: Float): Int {
        var curSkill: tool.Weapon.WeaponSkill = this.get_curSkill();
        curSkill.chargeMaxF = curSkill.secToFrames(this.get_curSkillInf().charge);
        this.stopCritFeedback();
        return this.set_cycle(0);
    };
            var fn4: ((Float) -> Void);
            fn4 = fn3;
            s.dynOnInterrupt = fn4;
            this.whirlwindDelayBetweenAttacks = (chainInf.charge - cast(chainInf.props.duration, Float)) / ((cast(chainInf.props.count, Int) : Int) - 1);
        }
    }

    public override function onBeforeCurSkillPrepare(): Void {
        var defaultLastAttackIndex: Int = this.skills.length - 1;
        if (defaultLastAttackIndex < super.get_cycle()) {
            super.set_cycle(0);
        } else {
            if (super.get_cycle() == defaultLastAttackIndex && !this.secondAttackHit) {
                super.set_cycle(0);
            }
        }
        if (super.get_cycle() == 0) {
            this.secondAttackHit = false;
            super.stopCritFeedback();
        }
    }

    public function launchWhirlwindAttack(): Void {
        this.curWhirlwindAttackCounter = 0;
    }

    public function updateWhirlwindAttack(ratio: Float): Void {
        if (this.destroyed) {
            return;
        }
        var curSkill: tool.Weapon.WeaponSkill = super.get_curSkill();
        var value: Float = curSkill.chargeMaxF - curSkill.chargeF;
        var chargeMaxF2: Float = curSkill.chargeMaxF;
        var chargeMaxF2_2: Float;
        if (value < 0.0) {
            chargeMaxF2_2 = 0.0;
        } else {
            if (chargeMaxF2 < value) {
                chargeMaxF2_2 = chargeMaxF2;
            } else {
                chargeMaxF2_2 = value;
            }
        }
        var elapsedCharge: Float = curSkill.framesToSec(chargeMaxF2_2);
        if (this.curWhirlwindAttackCounter == 0) {
            var propsDuration: Float = cast(super.get_curSkillInf().props.duration, Float);
            if (propsDuration < elapsedCharge) {
                var loop: AnimManager;
                loop = this.owner.spr.get_anim().play(super.get_curSkillInf().animId, null, null).loop(null);
                var animSpd: Float;
                animSpd = cast(super.get_curSkillInf().animSpd, Float);
                if (!loop.destroyed && loop.stack.length > 0) {
                    loop.stack[loop.stack.length - 1].speed = animSpd;
                }
                this.playWhirlwindIntermediateAttack();
            }
        } else {
            if (cast(super.get_curSkillInf().props.duration, Float) + this.whirlwindDelayBetweenAttacks * this.curWhirlwindAttackCounter < elapsedCharge) {
                this.playWhirlwindIntermediateAttack();
            }
        }
    }

    public override function onExecute(): Bool {
        super.onExecute();
        return this.playAttack();
    }

    public function playAttack(): Bool {
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.3);
        var owner2: en.Hero = this.owner;
        var value: Float = cast(super.get_curSkillInf().props.range, Float) * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var n: Int = (value > 0.0 ? 1 : -1);
            var value2: Float = 0.5 + (owner2.dx + owner2.bdx + (value < 0.0 ? -value : value)) * 5.0;
            var value3: Float;
            if (owner2.get_pf() == null) {
                value3 = 0.0;
            } else {
                var value4: Float;
                value4 = owner2.cx + owner2.xr;
                var left: Int;
                if (n == -1) {
                    left = owner2.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner2.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var value5: Float;
                value5 = value4 - left;
                value3 = (value5 < 0.0 ? -value5 : value5);
            }
            if (value2 < value3) {
                (cast owner2 : Entity).bump(value, 0.0, true);
            }
        }
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner3._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner3._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e2: Entity;
            e2 = e.next();
            if (super.canHit(e2, null)) {
                this.hitFromWeapon(e2);
                anyHit = true;
            }
        }
        if (super.get_cycle() == 1 && anyHit) {
            super.setCritFeedback(cast 99999);
            this.secondAttackHit = true;
        }
        return anyHit;
    }

    public function playWhirlwindIntermediateAttack(): Void {
        if (this.skills == null) {
            return;
        }
        var curSkill: tool.Weapon.WeaponSkill = super.get_curSkill();
        var chargeRatio: Float = if (curSkill.chargeF <= 0.01) 1.0 else {
            var v: Float = 1.0 - curSkill.chargeF / (curSkill.chargeMaxF * curSkill.chargeMul);
            (v < 0.0 ? 0.0 : (v > 1.0 ? 1.0 : v));
        };
        if (!this.destroyed && !this.owner.destroyed) {
            var area: tool.Area = (this.areas != null ? this.areas[super.get_cycle()] : null);
            super.doAreaEffect(area);
            var onExecute: Bool = this.onExecute();
            if (!this.destroyed && !this.owner.destroyed) {
                this.owner.onInvisibilityBreakingAction();
                if (onExecute && !this.disableSounds && !this.customSoundManagement) {
                    super.playHitSfx(null, null);
                }
                if (super.canComboNextSkillEarly()) {
                    var ownerCd: tool.Cooldown;
                    ownerCd = this.owner.cd;
                    var n: Int;
                    n = 387973120 | (this.item.permanentId & 2097151);
                    var ownerCd2: tool.Cooldown;
                    ownerCd2 = this.owner.cd;
                    ownerCd._setF(n, cast(super.get_curSkillInf().earlyCombo, Float) * ownerCd2.baseFps, false);
                    var ownerCd3: tool.Cooldown;
                    ownerCd3 = this.owner.cd;
                    var n2: Int;
                    n2 = 390070272 | (this.item.permanentId & 2097151);
                    ownerCd3._setF(n2, this.owner.cd.baseFps, false);
                }
                super.setCycleLossCD();
                super.incrementCycle();
            }
        }
        this.curWhirlwindAttackCounter++;
        super.set_cycle(this.skills.length - 1);
        this.skills[super.get_cycle()].dynOnFxFrame();
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        var rand: libs.Rand = null;
        var flag: Bool = false;
        var dur: Float;
        var propsDuration2: String;
        var value: Float;
        var value2: Float;
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, super.isLastCycle());
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.hitResult != HitResult.Miss) {
            e.bump(this.owner.dir * (cast(super.get_curSkillInf().props.bump, Float)), 0.0, null);
        }
        if (this.item.hasAffix("Whirlwind") && super.isLastCycle() && atk.isSuccess() && e.life <= 0) {
            var propsDuration: Null<Float> = (cast Data.affix.byId.get("Whirlwind") : Rows.AffixRow).props.duration;
            if (propsDuration == null) {
                dur = 0.0;
            } else {
                var typeof: Type.ValueType = Type.typeof(propsDuration);
                switch (typeof) {
                    case TInt, TFloat:
                        dur = cast(propsDuration, Float);
                    case TBool:
                        dur = (cast(propsDuration, Bool) == true ? 1.0 : 0.0);
                    case TClass(var33):
                        if (var33 != hl.types.ArrayBase) {
                            if (var33 != String) {
                                dur = 0.0;
                            } else {
                                propsDuration2 = (propsDuration == null ? null : Std.string(propsDuration));
                                dur = cast(Std.parseInt("0x" + propsDuration2.substr(1, 999)), Int);
                            }
                        } else {
                            var propsDuration3: Array<Float> = cast cast propsDuration;
                            if (propsDuration3.length == 1) {
                                if (flag || Cdb.NO_RANDOM) {
                                    dur = propsDuration3[0];
                                } else {
                                    var propsDuration4: Float = propsDuration3[0];
                                    if (rand == null) {
                                        value = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        value = 0.9 + rand.rand() * 0.20000000000000007;
                                    }
                                    var value3: Float = propsDuration4 * value;
                                    value2 = (Type.typeof(propsDuration3[0]) == Type.ValueType.TInt ? Std.int((value3 > 0.0 ? value3 + 0.5 : (value3 < 0.0 ? value3 - 0.5 : 0.0))) : value3);
                                    dur = value2;
                                }
                            } else {
                                if (flag) {
                                    dur = (propsDuration3[0] + propsDuration3[1]) * 0.5;
                                } else {
                                    if (rand == null) {
                                        var propsDuration5: Float = propsDuration3[0];
                                        var propsDuration6: Float = propsDuration3[1];
                                        dur = propsDuration5 + Math.random() * (propsDuration6 - propsDuration5);
                                    } else {
                                        var propsDuration7: Float = propsDuration3[0];
                                        dur = propsDuration7 + rand.rand() * (propsDuration3[1] - propsDuration7);
                                    }
                                }
                            }
                        }
                    default:
                        dur = 0.0;
                }
            }
            this.addWhirlwindDur(dur);
        }
    }

    public function addWhirlwindDur(sec: Float): Void {
        var curSkill: tool.Weapon.WeaponSkill = super.get_curSkill();
        var secToFrames: Float = curSkill.secToFrames(sec);
        curSkill.chargeMaxF += secToFrames;
        curSkill.chargeF += secToFrames;
    }
}

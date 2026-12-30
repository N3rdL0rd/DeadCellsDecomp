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
        var play2: AnimManager = this.owner.spr.get_anim().play(chainInf.props.altAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.5;
        }
        play2.stopOnLastFrame();
        this.launchWhirlwindAttack();
        return;
    };
            s.dynOnCharging = this.updateWhirlwindAttack;
            var var13: (Void -> Int) = function(): Int {
        var curSkill: tool.Weapon.WeaponSkill = this.get_curSkill();
        curSkill.chargeMaxF = curSkill.secToFrames(this.get_curSkillInf().charge);
        this.stopCritFeedback();
        this.owner.spr.get_anim().stopWithStateAnims();
        return this.set_cycle(0);
    };
            var var21: (Void -> Void);
            var21 = var13;
            s.dynOnChargeComplete = var21;
            s.dynOnAttackAnim = __anon_36258;
            s.dynOnExecute = __anon_36259;
            var var14: ((Float) -> Int) = function(r: Float): Int {
        var curSkill: tool.Weapon.WeaponSkill = this.get_curSkill();
        curSkill.chargeMaxF = curSkill.secToFrames(this.get_curSkillInf().charge);
        this.stopCritFeedback();
        return this.set_cycle(0);
    };
            var var24: ((Float) -> Void);
            var24 = var14;
            s.dynOnInterrupt = var24;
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
        var var28: Float = curSkill.chargeMaxF - curSkill.chargeF;
        var chargeMaxF2: Float = curSkill.chargeMaxF;
        var var8: Float;
        if (var28 < 0.0) {
            var8 = 0.0;
        } else {
            if (chargeMaxF2 < var28) {
                var8 = chargeMaxF2;
            } else {
                var8 = var28;
            }
        }
        var elapsedCharge: Float = curSkill.framesToSec(var8);
        if (this.curWhirlwindAttackCounter == 0) {
            var propsDuration: Float = cast(super.get_curSkillInf().props.duration, Float);
            if (propsDuration < elapsedCharge) {
                var loop2: AnimManager;
                loop2 = this.owner.spr.get_anim().play(super.get_curSkillInf().animId, null, null).loop(null);
                var animSpd2: Float;
                animSpd2 = cast(super.get_curSkillInf().animSpd, Float);
                if (!loop2.destroyed && loop2.stack.length > 0) {
                    loop2.stack[loop2.stack.length - 1].speed = animSpd2;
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
        var var35: Float = cast(super.get_curSkillInf().props.range, Float) * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var var37: Int = (var35 > 0.0 ? 1 : -1);
            var var45: Float = 0.5 + (owner2.dx + owner2.bdx + (var35 < 0.0 ? -var35 : var35)) * 5.0;
            var var47: Float;
            if (owner2.get_pf() == null) {
                var47 = 0.0;
            } else {
                var var51: Float;
                var51 = owner2.cx + owner2.xr;
                var var53: Int;
                if (var37 == -1) {
                    var53 = owner2.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner2.get_pf();
                    var53 = pf.left + pf.wid - 1 + 1;
                }
                var var60: Float;
                var60 = var51 - var53;
                var47 = (var60 < 0.0 ? -var60 : var60);
            }
            if (var45 < var47) {
                (cast owner2 : Entity).bump(var35, 0.0, true);
            }
        }
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner3._team == null) {
            e = null;
        } else {
            var var65: tool.Team = owner3._team;
            e = var65.opponentsIterator.reset(var65);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1);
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
            var var12: tool.Area = (this.areas != null ? this.areas[super.get_cycle()] : null);
            super.doAreaEffect(var12);
            var onExecute2: Bool = this.onExecute();
            if (!this.destroyed && !this.owner.destroyed) {
                this.owner.onInvisibilityBreakingAction();
                if (onExecute2 && !this.disableSounds && !this.customSoundManagement) {
                    super.playHitSfx(null, null);
                }
                if (super.canComboNextSkillEarly()) {
                    var ownerCd: tool.Cooldown;
                    ownerCd = this.owner.cd;
                    var var55: Int;
                    var55 = 387973120 | (this.item.permanentId & 2097151);
                    var ownerCd2: tool.Cooldown;
                    ownerCd2 = this.owner.cd;
                    ownerCd._setF(var55, cast(super.get_curSkillInf().earlyCombo, Float) * ownerCd2.baseFps, false);
                    var ownerCd3: tool.Cooldown;
                    ownerCd3 = this.owner.cd;
                    var var86: Int;
                    var86 = 390070272 | (this.item.permanentId & 2097151);
                    ownerCd3._setF(var86, this.owner.cd.baseFps, false);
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
        var var27: libs.Rand = null;
        var var57: Bool = false;
        var dur: Float;
        var var46: String;
        var var39: Float;
        var var109: Float;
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
                var typeof2: Type.ValueType = Type.typeof(propsDuration);
                switch (typeof2) {
                    case TInt, TFloat:
                        dur = cast(propsDuration, Float);
                    case TBool:
                        dur = (cast(propsDuration, Bool) == true ? 1.0 : 0.0);
                    case TClass(var33):
                        if (var33 != hl.types.ArrayBase) {
                            if (var33 != String) {
                                dur = 0.0;
                            } else {
                                var46 = (propsDuration == null ? null : Std.string(propsDuration));
                                dur = cast(Std.parseInt("0x" + var46.substr(1, 999)), Int);
                            }
                        } else {
                            var var36: Array<Float> = cast cast propsDuration;
                            if (var36.length == 1) {
                                if (var57 || Cdb.NO_RANDOM) {
                                    dur = var36[0];
                                } else {
                                    var var74: Float = var36[0];
                                    if (var27 == null) {
                                        var39 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var39 = 0.9 + var27.rand() * 0.20000000000000007;
                                    }
                                    var var96: Float = var74 * var39;
                                    var109 = (Type.typeof(var36[0]) == Type.ValueType.TInt ? Std.int((var96 > 0.0 ? var96 + 0.5 : (var96 < 0.0 ? var96 - 0.5 : 0.0))) : var96);
                                    dur = var109;
                                }
                            } else {
                                if (var57) {
                                    dur = (var36[0] + var36[1]) * 0.5;
                                } else {
                                    if (var27 == null) {
                                        var var127: Float = var36[0];
                                        var var133: Float = var36[1];
                                        dur = var127 + Math.random() * (var133 - var127);
                                    } else {
                                        var var143: Float = var36[0];
                                        dur = var143 + var27.rand() * (var36[1] - var143);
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
        var secToFrames2: Float = curSkill.secToFrames(sec);
        curSkill.chargeMaxF += secToFrames2;
        curSkill.chargeF += secToFrames2;
    }

    public static function __anon_36258(): Void {
    }

    public static function __anon_36259(r: Float): Void {
    }
}

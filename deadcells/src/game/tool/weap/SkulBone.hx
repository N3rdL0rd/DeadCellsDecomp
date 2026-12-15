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

    public override function initSkill(idx: Int, chainInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }, s: tool.Weapon.WeaponSkill): Void {
        var var21: (Void -> Void);
        var var24: ((Float) -> Void);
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
        var var8: Float;
        var loop2: AnimManager;
        var animSpd2: Float;
        if (this.destroyed) {
            return;
        }
        var curSkill: tool.Weapon.WeaponSkill = super.get_curSkill();
        var var28: Float = curSkill.chargeMaxF - curSkill.chargeF;
        var chargeMaxF2: Float = curSkill.chargeMaxF;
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
                loop2 = this.owner.spr.get_anim().play(super.get_curSkillInf().animId, null, null).loop(null);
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
        var var47: Float;
        var var51: Float;
        var var53: Int;
        var pf: Platform;
        var var60: Float;
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.3);
        var owner2: en.Hero = this.owner;
        var var35: Float = cast(super.get_curSkillInf().props.range, Float) * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var var37: Int = (var35 > 0.0 ? 1 : -1);
            var var45: Float = 0.5 + (owner2.dx + owner2.bdx + (var35 < 0.0 ? -var35 : var35)) * 5.0;
            if (owner2.get_pf() == null) {
                var47 = 0.0;
            } else {
                var51 = owner2.cx + owner2.xr;
                if (var37 == -1) {
                    var53 = owner2.get_pf().left;
                } else {
                    pf = owner2.get_pf();
                    var53 = pf.left + pf.wid - 1 + 1;
                }
                var60 = var51 - var53;
                var47 = (var60 < 0.0 ? -var60 : var60);
            }
            if (var45 < var47) {
                owner2.bump(var35, 0.0, true);
            }
        }
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        if (owner3._team == null) {
            e = null;
        } else {
            var var65: tool.Team = owner3._team;
            e = var65.opponentsIterator.reset(var65);
        }
        while (e.hasNext()) {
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
        var var12: tool.Area;
        var ownerCd: tool.Cooldown;
        var var55: Int;
        var ownerCd2: tool.Cooldown;
        var var65: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var ownerCd3: tool.Cooldown;
        var var86: Int;
        var var94: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        if (this.skills == null) {
            return;
        }
        var curSkill: tool.Weapon.WeaponSkill = super.get_curSkill();
        if (curSkill.chargeF > 0.01) {
            var var35: Float = 1.0 - curSkill.chargeF / (curSkill.chargeMaxF * curSkill.chargeMul);
            if (var35 >= 0.0) {
                if (!(1.0 < var35)) {
                }
            }
        }
        if (!this.destroyed && !this.owner.destroyed) {
            if (this.areas != null) {
                var12 = this.areas[super.get_cycle()];
            } else {
                var12 = null;
            }
            super.doAreaEffect(var12);
            var onExecute2: Bool = this.onExecute();
            if (!this.destroyed && !this.owner.destroyed) {
                this.owner.onInvisibilityBreakingAction();
                if (onExecute2 && !this.disableSounds && !this.customSoundManagement) {
                    super.playHitSfx(null, null, false, null, null);
                }
                if (super.canComboNextSkillEarly()) {
                    ownerCd = this.owner.cd;
                    var55 = 387973120 | (this.item.permanentId & 2097151);
                    ownerCd2 = this.owner.cd;
                    var65 = Math.ffloor(cast(super.get_curSkillInf().earlyCombo, Float) * ownerCd2.baseFps * 1000.0) / 1000.0;
                    get2 = ownerCd.fastCheck.get(var55);
                    if (get2 == null || !(var65 < get2.frames) || !false) {
                        if (var65 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                ownerCd.cdList.remove(get2);
                                get2.frames = 0.0;
                                ownerCd.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var65;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(var55, var65);
                                ownerCd.fastCheck.set(var55, cdInst);
                                ownerCd.cdList.push(cdInst);
                            }
                        }
                    }
                    ownerCd3 = this.owner.cd;
                    var86 = 390070272 | (this.item.permanentId & 2097151);
                    var94 = Math.ffloor(this.owner.cd.baseFps * 1000.0) / 1000.0;
                    get3 = ownerCd3.fastCheck.get(var86);
                    if (get3 == null || !(var94 < get3.frames) || !false) {
                        if (var94 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                ownerCd3.cdList.remove(get3);
                                get3.frames = 0.0;
                                ownerCd3.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var94;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(var86, var94);
                                ownerCd3.fastCheck.set(var86, cdInst2);
                                ownerCd3.cdList.push(cdInst2);
                            }
                        }
                    }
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
        var dur: Float;
        var typeof2: Type.ValueType;
        var var46: String;
        var var36: Array<Float>;
        var var74: Float;
        var var39: Float;
        var var84: Float;
        var var96: Float;
        var var109: Float;
        var var127: Float;
        var var143: Float;
        var var151: Float;
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, super.isLastCycle());
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.hitResult != HitResult.Miss) {
            var ownerDir: Int = this.owner.dir;
            var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
            e.bump(ownerDir * propsBump, 0.0, null);
        }
        if (this.item.hasAffix("Whirlwind") && super.isLastCycle() && atk.isSuccess() && e.life <= 0) {
            var propsDuration: Null<Float> = (cast Data.affix.byId.get("Whirlwind") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.duration;
            if (propsDuration == null) {
                dur = 0.0;
            } else {
                typeof2 = Type.typeof(propsDuration);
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
                                if (propsDuration == null) {
                                    var46 = null;
                                } else {
                                    var46 = Std.string(propsDuration);
                                }
                                dur = cast(Std.parseInt("0x" + var46.substr(1, 999)), Int);
                            }
                        } else {
                            var36 = cast cast propsDuration;
                            if (var36.length == 1) {
                                if (!false && !Cdb.NO_RANDOM) {
                                    var74 = var36[0];
                                    if (null == null) {
                                        var39 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var84 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var84;
                                        var39 = 0.9 + ((Std.int(var84) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var96 = var74 * var39;
                                    if (Type.typeof(var36[0]) == Type.ValueType.TInt) {
                                        var109 = Std.int((var96 > 0.0 ? var96 + 0.5 : (var96 < 0.0 ? var96 - 0.5 : 0.0)));
                                    } else {
                                        var109 = var96;
                                    }
                                    dur = var109;
                                } else {
                                    dur = var36[0];
                                }
                            } else {
                                if (false) {
                                    dur = (var36[0] + var36[1]) * 0.5;
                                } else {
                                    if (null == null) {
                                        var127 = var36[0];
                                        dur = var127 + Math.random() * (var36[1] - var127);
                                    } else {
                                        var143 = var36[0];
                                        var151 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var151;
                                        dur = var143 + ((Std.int(var151) & 1073741823) : Int) % 10007 / 10007.0 * (var36[1] - var143);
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

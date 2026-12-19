// This file has been completely decompiled.
package en.mob.boss.giant;

import tool.skill.OldSkill;
import level.LevelMap;
import libs.RandDeck;
import tool.Cooldown.__ClosureCtx_14185;
class Hand extends en.mob.boss.giant.HandBase {
    public static var actionDeck1: RandDeck;
    public static var actionDeck2: RandDeck;
    public static var lastAction: en.mob.boss.giant.GHAction;
    public static var N_CONSECUTIVE_STOMPS: Int = 6;
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.boss.giant.Hand);
    public static var __eclids: Array<Int> = [28913, 44164, 32068, 38538];

    public var superCharges: Int;
    public var consecutiveStompCount: Int;

    public function new(giant: en.mob.boss.Giant, right: Bool, damageTier: Int, lifeTier: Int) {
        super(giant, right, damageTier, lifeTier);
        this.superCharges = 0;
        this.consecutiveStompCount = 0;
    }

    public static function create(giant: en.mob.boss.Giant, right: Bool, damageTier: Int, lifeTier: Int): en.mob.boss.giant.Hand {
        var e: en.mob.boss.giant.Hand = new en.mob.boss.giant.Hand(giant, right, damageTier, lifeTier);
        e.init();
        return e;
    }

    public override function get_idleX(): Float {
        return (this.giant.combatZoneCXMid + 0.5 + (this.right ? 5 : -5)) * 24.0;
    }

    public override function get_idleY(): Float {
        return (this.giant.combatZoneCYMax - 1 - 1) * 24;
    }

    public override function init(): Void {
        if (en.mob.boss.giant.Hand.actionDeck1 == null) {
            en.mob.boss.giant.Hand.actionDeck1 = new RandDeck(null);
            en.mob.boss.giant.Hand.actionDeck1.push(en.mob.boss.giant.GHAction.GH_Stomp);
            en.mob.boss.giant.Hand.actionDeck1.push(en.mob.boss.giant.GHAction.GH_Swipe);
            en.mob.boss.giant.Hand.actionDeck1.push(en.mob.boss.giant.GHAction.GH_ShootGrid);
            en.mob.boss.giant.Hand.actionDeck1.push(en.mob.boss.giant.GHAction.GH_ChargeSuper);
            en.mob.boss.giant.Hand.actionDeck1.shuffle();
        }
        if (en.mob.boss.giant.Hand.actionDeck2 == null) {
            en.mob.boss.giant.Hand.actionDeck2 = new RandDeck(null);
            en.mob.boss.giant.Hand.actionDeck2.push(en.mob.boss.giant.GHAction.GH_Stomp);
            en.mob.boss.giant.Hand.actionDeck2.push(en.mob.boss.giant.GHAction.GH_Swipe);
            en.mob.boss.giant.Hand.actionDeck2.push(en.mob.boss.giant.GHAction.GH_ShootGrid);
            en.mob.boss.giant.Hand.actionDeck2.push(en.mob.boss.giant.GHAction.GH_DoubleStomp);
            en.mob.boss.giant.Hand.actionDeck2.push(en.mob.boss.giant.GHAction.GH_ChargeSuper);
            en.mob.boss.giant.Hand.actionDeck2.shuffle();
        }
        super.init();
    }

    public function getSuperCharges(): Int {
        return this.superCharges;
    }

    public function increaseSuperCharge(): Int {
        if (this.superCharges >= 3) {
            return this.superCharges;
        }
        return ++this.superCharges;
    }

    public override function canChoose(): Bool {
        var var3: en.mob.boss.giant.Hand;
        if (super.canChoose()) {
            if (this.right) {
                var3 = this.giant.leftHand;
            } else {
                var3 = this.giant.rightHand;
            }
        } else {
            return false;
        }
        return var3.curAction == en.mob.boss.giant.GHAction.GH_Idle;
    }

    public override function canChooseAction(newAction: en.mob.boss.giant.GHAction): Bool {
        var var9: Bool;
        if (super.canChooseAction(newAction) && newAction != en.mob.boss.giant.Hand.lastAction) {
            var9 = en.mob.boss.giant.Hand.lastAction == en.mob.boss.giant.GHAction.GH_DoubleStomp && newAction == en.mob.boss.giant.GHAction.GH_ShootGrid;
        } else {
            return false;
        }
        return !var9;
    }

    public override function onRecover(): Void {
        this.setCollisions(false);
        var var3: en.mob.boss.giant.Hand;
        if (this.right) {
            var3 = this.giant.leftHand;
        } else {
            var3 = this.giant.rightHand;
        }
        var3.removeAllAffects(5);
        this.giant.onHandRecover(this);
    }

    public override function chooseAction(): en.mob.boss.giant.GHAction {
        var newAction: en.mob.boss.giant.GHAction = en.mob.boss.giant.GHAction.GH_Idle;
        if (this.giant.forcedNextAttack != null) {
            newAction = this.giant.forcedNextAttack;
            if (newAction == en.mob.boss.giant.GHAction.GH_ShootGrid) {
                this.laserViseOnlyOnNextShoot = true;
            }
            this.giant.forcedNextAttack = null;
        } else {
            if (this.superCharges >= 3) {
                var var18: en.mob.boss.giant.GHAction;
                if (this.right) {
                    var18 = en.mob.boss.giant.GHAction.GH_StompHell;
                } else {
                    var18 = en.mob.boss.giant.GHAction.GH_BulletHell;
                }
                newAction = var18;
            } else {
                var actionDeck: RandDeck;
                if (this.giant.handSecondActionDeck()) {
                    actionDeck = en.mob.boss.giant.Hand.actionDeck2;
                } else {
                    actionDeck = en.mob.boss.giant.Hand.actionDeck1;
                }
                newAction = actionDeck.pop();
                if (en.mob.boss.giant.Hand.lastAction != null) {
                    var maxTries: Int;
                    maxTries = actionDeck.size;
                    var tries: Int;
                    tries = 0;
                    while (!this.canChooseAction(newAction)) {
                        if (tries >= maxTries) {
                            break;
                        }
                        newAction = actionDeck.pop();
                        tries++;
                    }
                    var canChooseAction2: Bool;
                    canChooseAction2 = this.canChooseAction(newAction);
                    if (!canChooseAction2) {
                        newAction = en.mob.boss.giant.GHAction.GH_Idle;
                    }
                }
            }
        }
        if (newAction == en.mob.boss.giant.GHAction.GH_DoubleStomp) {
            var var12: en.mob.boss.giant.Hand;
            if (this.right) {
                var12 = this.giant.leftHand;
            } else {
                var12 = this.giant.rightHand;
            }
            var12.setAction(en.mob.boss.giant.GHAction.GH_DoubleStomp);
        }
        en.mob.boss.giant.Hand.lastAction = newAction;
        return newAction;
    }

    public function onHandLand(): Void {
        this.delayer.addS("resetAction", this.resetAction, 4.0);
        this.setCollisions(true);
    }

    public override function updateGrounded(): Void {
        this.hasGravity = true;
        var var19: Bool;
        if (this._level != null) {
            var var4: LevelMap;
            if (this._level == null) {
                var4 = null;
            } else {
                var4 = this._level.map;
            }
            if (var4 != null) {
                var var25: LevelMap;
                if (this._level == null) {
                    var25 = null;
                } else {
                    var25 = this._level.map;
                }
                var cx2: Int;
                cx2 = this.cx;
                var var27: Int;
                var27 = this.cy + 1;
                var var51: LevelMap;
                var var53: Int;
                var var54: Int;
                if (cx2 < 0 || cx2 >= var25.wid || var27 < 0 || var27 >= var25.hei || var25.collisions[cx2 + var27 * var25.wid] & 1 != 0) {
                    var yr2: Float;
                    yr2 = this.yr;
                    var var9: LevelMap;
                    if (this._level == null) {
                        var9 = null;
                    } else {
                        var9 = this._level.map;
                    }
                    var groundYr: Float;
                    groundYr = var9.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= groundYr && this.dy == 0.0) {
                        var19 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var51 = null;
                            } else {
                                var51 = this._level.map;
                            }
                            var53 = this.cx;
                            var54 = this.cy;
                            var19 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                        } else {
                            var19 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var51 = null;
                        } else {
                            var51 = this._level.map;
                        }
                        var53 = this.cx;
                        var54 = this.cy;
                        var19 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                    } else {
                        var19 = false;
                    }
                }
            } else {
                var19 = false;
            }
        } else {
            var19 = false;
        }
        if (var19 && !this.landed) {
            this.landed = true;
            this.onHandLand();
        }
    }

    public override function updateDoubleStomp(): Void {
        this.hasGravity = false;
        var cx: Int;
        if (this.cd.fastCheck.exists(1084227584)) {
            var targetX: Int = (this.giant.combatZoneCXMid + (this.right ? 2 : -2)) * 24;
            var giantCombatZoneCXMid: Int = this.giant.combatZoneCXMid;
            var var9: en.mob.boss.giant.Hand;
            if (this.right) {
                var9 = this.giant.leftHand;
            } else {
                var9 = this.giant.rightHand;
            }
            var otherTargetX: Int = (giantCombatZoneCXMid + (var9.right ? 2 : -2)) * 24;
            var var72: Float = (this.cx + this.xr) * 24.0;
            var var77: Float = (this.cy + this.yr) * 24.0;
            var var85: Float = (this.giant.combatZoneCYMax - 1 - 5) * 24;
            var var19: Bool;
            if (Math.sqrt((var72 - targetX) * (var72 - targetX) + (var77 - var85) * (var77 - var85)) < 2.0) {
                var var96: en.mob.boss.giant.Hand;
                if (this.right) {
                    var96 = this.giant.leftHand;
                } else {
                    var96 = this.giant.rightHand;
                }
                var var103: Float;
                var103 = (var96.cx + var96.xr) * 24.0;
                var var18: en.mob.boss.giant.Hand;
                if (this.right) {
                    var18 = this.giant.leftHand;
                } else {
                    var18 = this.giant.rightHand;
                }
                var var112: Float;
                var112 = (var18.cy + var18.yr) * 24.0;
                var var121: Float;
                var121 = (this.giant.combatZoneCYMax - 1 - 5) * 24;
                var19 = Math.sqrt((var103 - otherTargetX) * (var103 - otherTargetX) + (var112 - var121) * (var112 - var121)) < 2.0;
            } else {
                var19 = false;
            }
            if (var19) {
                var oldSkill: OldSkill;
                oldSkill = super.getOldSkill("doubleStomp");
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "doubleStomp";
                }
                Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                var var138: en.mob.boss.giant.Hand;
                if (this.right) {
                    var138 = this.giant.leftHand;
                } else {
                    var138 = this.giant.rightHand;
                }
                var oldSkill2: OldSkill;
                oldSkill2 = var138.getOldSkill("doubleStomp");
                if (!Std.is(oldSkill2, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "doubleStomp";
                }
                Std.downcast(oldSkill2, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
            } else {
                if (this.moveTargetReached) {
                    super.moveTo(targetX, (this.giant.combatZoneCYMax - 1 - 5) * 24, 0.1, null);
                }
            }
        }
        if (this.cd.fastCheck.exists(1080033280)) {
            var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("doubleStomp");
            this.dy += cast(inf.props.speed, Float);
            if ((this.cy + this.yr) * 24.0 >= (this.giant.combatZoneCYMax - 1 + 1) * 24) {
                var keepGoing: Bool;
                keepGoing = true;
                var dir: Int;
                dir = (this.right ? 1 : -1);
                var var193: Int;
                var193 = this.giant.combatZoneCWid + 2;
                for (d in 0...var193) {
                    cx = this.cx + -dir * 2 + d * dir;
                    var var40: Bool;
                    if (keepGoing) {
                        var var38: LevelMap;
                        if (this._level == null) {
                            var38 = null;
                        } else {
                            var38 = this._level.map;
                        }
                        var var203: Int;
                        var203 = this.giant.combatZoneCYMax - 1 + 1;
                        var40 = cx < 0 || cx >= var38.wid || var203 < 0 || var203 >= var38.hei || var38.collisions[cx + var203 * var38.wid] & 1 != 0;
                    } else {
                        var40 = false;
                    }
                    var var239: Bool;
                    if (var40) {
                        var var217: LevelMap;
                        if (this._level == null) {
                            var217 = null;
                        } else {
                            var217 = this._level.map;
                        }
                        var var222: Int;
                        var222 = this.giant.combatZoneCYMax - 1;
                        var239 = !(cx < 0 || cx >= var217.wid || var222 < 0 || var222 >= var217.hei || var217.collisions[cx + var222 * var217.wid] & 1 != 0);
                    } else {
                        var239 = false;
                    }
                    if (var239) {
                        var var47: (Void -> Void);
                        var47 = () -> __anon_30279(__ClosureCtx_14185.Ctx(this.shockWaveHit, (cx + 0.5) * 24.0, (this.giant.combatZoneCYMax - 1 + 1) * 24, inf.props.power2));
                        this.delayer.addS(null, var47, d * 0.05);
                    } else {
                        keepGoing = true;
                    }
                }
                this._level.viewport.shakeS(0.0, 3.0, 2.0);
                this._level.viewport.bumpAng(1.57, 6.0);
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                cd2._unsetK(1080033280);
                super.lockAiS(inf.lockAiAfter);
                super.cancelVelocities();
                this.delayer.addS("resetAction", this.resetAction, inf.lockAiAfter);
                if (this.right) {
                    this.giant.createStalactiteWave();
                    var oldSkill3: OldSkill;
                    oldSkill3 = super.getOldSkill("doubleStomp");
                    if (!Std.is(oldSkill3, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "doubleStomp";
                    }
                    Std.downcast(oldSkill3, tool.skill.OldMobSkill).playHitSfx(null, null, false, 0.0, null);
                }
            }
        }
    }

    public override function updateStompHell(): Void {
        this.hasGravity = false;
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("stompHell");
        if (this.cd.fastCheck.exists(142606336)) {
            if (this.cd.fastCheck.exists(144703488)) {
                this.dy += cast(inf.props.speed, Float);
                if ((this.cy + this.yr) * 24.0 >= (this.giant.combatZoneCYMax - 1 + 1) * 24) {
                    var keepLeft: Bool;
                    keepLeft = true;
                    var keepRight: Bool;
                    keepRight = true;
                    var giantCombatZoneCWid: Int;
                    giantCombatZoneCWid = this.giant.combatZoneCWid;
                    for (d in 0...giantCombatZoneCWid) {
                        var cxL: Int;
                        cxL = this.cx + d * -1;
                        var cxR: Int;
                        cxR = this.cx + d;
                        var var23: Bool;
                        if (keepLeft) {
                            var var20: LevelMap;
                            if (this._level == null) {
                                var20 = null;
                            } else {
                                var20 = this._level.map;
                            }
                            var var84: Int;
                            var84 = this.giant.combatZoneCYMax - 1 + 1;
                            var23 = cxL < 0 || cxL >= var20.wid || var84 < 0 || var84 >= var20.hei || var20.collisions[cxL + var84 * var20.wid] & 1 != 0;
                        } else {
                            var23 = false;
                        }
                        var var120: Bool;
                        if (var23) {
                            var var98: LevelMap;
                            if (this._level == null) {
                                var98 = null;
                            } else {
                                var98 = this._level.map;
                            }
                            var var103: Int;
                            var103 = this.giant.combatZoneCYMax - 1;
                            var120 = !(cxL < 0 || cxL >= var98.wid || var103 < 0 || var103 >= var98.hei || var98.collisions[cxL + var103 * var98.wid] & 1 != 0);
                        } else {
                            var120 = false;
                        }
                        if (var120) {
                            var var31: (Void -> Void);
                            var31 = () -> __anon_30280(__ClosureCtx_14185.Ctx(this.shockWaveHit, (cxL + 0.5) * 24.0, (this.giant.combatZoneCYMax - 1 + 1) * 24, inf.props.power2));
                            this.delayer.addS(null, var31, d * 0.05);
                        } else {
                            keepLeft = false;
                        }
                        var var36: Bool;
                        if (keepRight) {
                            var var140: LevelMap;
                            if (this._level == null) {
                                var140 = null;
                            } else {
                                var140 = this._level.map;
                            }
                            var var147: Int;
                            var147 = this.giant.combatZoneCYMax - 1 + 1;
                            var36 = cxR < 0 || cxR >= var140.wid || var147 < 0 || var147 >= var140.hei || var140.collisions[cxR + var147 * var140.wid] & 1 != 0;
                        } else {
                            var36 = false;
                        }
                        var var187: Bool;
                        if (var36) {
                            var var165: LevelMap;
                            if (this._level == null) {
                                var165 = null;
                            } else {
                                var165 = this._level.map;
                            }
                            var var170: Int;
                            var170 = this.giant.combatZoneCYMax - 1;
                            var187 = !(cxR < 0 || cxR >= var165.wid || var170 < 0 || var170 >= var165.hei || var165.collisions[cxR + var170 * var165.wid] & 1 != 0);
                        } else {
                            var187 = false;
                        }
                        if (var187) {
                            var var206: (Void -> Void);
                            var206 = () -> __anon_30281(__ClosureCtx_14185.Ctx(this.shockWaveHit, (cxR + 0.5) * 24.0, (this.giant.combatZoneCYMax - 1 + 1) * 24, inf.props.power2));
                            this.delayer.addS(null, var206, d * 0.05);
                        } else {
                            keepRight = true;
                        }
                    }
                    this._level.viewport.shakeS(0.0, 1.5, 1.0);
                    this._level.viewport.bumpAng(1.57, 2.0);
                    var oldSkill: OldSkill;
                    oldSkill = super.getOldSkill("stomp");
                    if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "stomp";
                    }
                    Std.downcast(oldSkill, tool.skill.OldMobSkill).playHitSfx(null, null, false, 0.0, null);
                    var cd2: tool.Cooldown;
                    cd2 = this.cd;
                    cd2._unsetK(144703488);
                    super.cancelVelocities();
                    this.consecutiveStompCount--;
                }
            } else {
                if (this.consecutiveStompCount > 0) {
                    var dlen: Float;
                    dlen = (this.giant.combatZoneCXMax - this.giant.combatZoneCXMin - 4) * 24 / (en.mob.boss.giant.Hand.N_CONSECUTIVE_STOMPS - 1);
                    var targetX: Float;
                    targetX = (this.giant.combatZoneCXMin + 2) * 24 + dlen * (this.consecutiveStompCount - 1);
                    super.moveTo(targetX, (this.giant.combatZoneCYMax - 1 - 8) * 24, 0.15, null);
                    var var283: Float;
                    var283 = (this.cx + this.xr) * 24.0;
                    var var289: Float;
                    var289 = (this.cy + this.yr) * 24.0;
                    var var298: Float;
                    var298 = (this.giant.combatZoneCYMax - 1 - 8) * 24;
                    if (Math.sqrt((var283 - targetX) * (var283 - targetX) + (var289 - var298) * (var289 - var298)) < 2.0) {
                        var cd3: tool.Cooldown;
                        cd3 = this.cd;
                        cd3._setF(144703488, 99999.0 * this.cd.baseFps, false);
                    }
                } else {
                    super.lockAiS(inf.lockAiAfter);
                    this.delayer.addS("resetAction", this.resetAction, inf.lockAiAfter);
                    var cd4: tool.Cooldown;
                    cd4 = this.cd;
                    cd4._unsetK(142606336);
                }
            }
        }
    }

    public override function doIdle(): Void {
        this.hasGravity = false;
        var minDist: Int = 144;
        if ((this.giant.combatZoneCXMax - 2) * 24 < (this.cx + this.xr) * 24.0 || (this.cx + this.xr) * 24.0 < (this.giant.combatZoneCXMin + 2) * 24) {
            minDist = 96;
        }
        var idleX: Float = this.get_idleX();
        var var9: en.mob.boss.giant.Hand;
        if (this.right) {
            var9 = this.giant.leftHand;
        } else {
            var9 = this.giant.rightHand;
        }
        var dist: Float = (idleX - (var9.cx + var9.xr) * 24.0) * (this.right ? 1 : -1);
        if (dist < minDist) {
            var var11: en.mob.boss.giant.Hand;
            if (this.right) {
                var11 = this.giant.leftHand;
            } else {
                var11 = this.giant.rightHand;
            }
            super.moveTo((var11.cx + var11.xr) * 24.0 + minDist * (this.right ? 1 : -1), this.get_idleY(), 0.25, null);
        } else {
            super.moveTo(this.get_idleX(), this.get_idleY(), 0.25, null);
        }
    }

    public function setCollisions(v: Bool): Void {
        var tx: Int = this.groundedCX - 2;
        var ty: Int = this.giant.combatZoneCYMax - 1 - 4;
        var var7: LevelMap;
        if (this._level == null) {
            var7 = null;
        } else {
            var7 = this._level.map;
        }
        var c: Int = var7.collisions[tx + ty * var7.wid];
        var c1: Int = c | 4 | 32 | 8;
        c1 = (v ? c1 | 2 : c1 & -3);
        if (v) {
            c1 = c1 | 1;
            c = c1;
        } else {
            c1 = c1 & -2;
            c = c1;
        }
        var var10: LevelMap;
        if (this._level == null) {
            var10 = null;
        } else {
            var10 = this._level.map;
        }
        var10.collisions[tx + ty * var10.wid] = c;
        var var42: LevelMap;
        if (this._level == null) {
            var42 = null;
        } else {
            var42 = this._level.map;
        }
        c = var42.collisions[tx + 1 + ty * var42.wid];
        c1 = c | 4 | 32 | 8;
        c1 = (v ? c1 | 2 : c1 & -3);
        if (v) {
            c1 = c1 | 1;
            c = c1;
        } else {
            c1 = c1 & -2;
            c = c1;
        }
        var var62: LevelMap;
        if (this._level == null) {
            var62 = null;
        } else {
            var62 = this._level.map;
        }
        var62.collisions[tx + 1 + ty * var62.wid] = c;
        var var75: LevelMap;
        if (this._level == null) {
            var75 = null;
        } else {
            var75 = this._level.map;
        }
        c = var75.collisions[tx + 2 + ty * var75.wid];
        c1 = c | 4 | 32 | 8;
        c1 = (v ? c1 | 2 : c1 & -3);
        if (v) {
            c1 = c1 | 1;
            c = c1;
        } else {
            c1 = c1 & -2;
            c = c1;
        }
        var var95: LevelMap;
        if (this._level == null) {
            var95 = null;
        } else {
            var95 = this._level.map;
        }
        var95.collisions[tx + 2 + ty * var95.wid] = c;
        var var108: LevelMap;
        if (this._level == null) {
            var108 = null;
        } else {
            var108 = this._level.map;
        }
        c = var108.collisions[tx + 3 + ty * var108.wid];
        c1 = c | 4 | 32 | 8;
        c1 = (v ? c1 | 2 : c1 & -3);
        if (v) {
            c1 = c1 | 1;
            c = c1;
        } else {
            c1 = c1 & -2;
            c = c1;
        }
        var var128: LevelMap;
        if (this._level == null) {
            var128 = null;
        } else {
            var128 = this._level.map;
        }
        var128.collisions[tx + 3 + ty * var128.wid] = c;
        if (v) {
            var var141: LevelMap;
            if (this._level == null) {
                var141 = null;
            } else {
                var141 = this._level.map;
            }
            var141.addSpot(15, this.cx - 2, ty);
        } else {
            var var148: LevelMap;
            if (this._level == null) {
                var148 = null;
            } else {
                var148 = this._level.map;
            }
            var148.removeSpot(15, this.cx - 2, ty);
        }
        if (v) {
            var var155: LevelMap;
            if (this._level == null) {
                var155 = null;
            } else {
                var155 = this._level.map;
            }
            var155.addSpot(14, this.cx + 2, ty);
        } else {
            var var164: LevelMap;
            if (this._level == null) {
                var164 = null;
            } else {
                var164 = this._level.map;
            }
            var164.removeSpot(14, this.cx + 2, ty);
        }
        if (v) {
            var var171: LevelMap;
            if (this._level == null) {
                var171 = null;
            } else {
                var171 = this._level.map;
            }
            var171.addSpot(15, this.cx - 2, ty + 1);
        } else {
            var var182: LevelMap;
            if (this._level == null) {
                var182 = null;
            } else {
                var182 = this._level.map;
            }
            var182.removeSpot(15, this.cx - 2, ty + 1);
        }
        if (v) {
            var var191: LevelMap;
            if (this._level == null) {
                var191 = null;
            } else {
                var191 = this._level.map;
            }
            var191.addSpot(14, this.cx + 2, ty + 1);
        } else {
            var var202: LevelMap;
            if (this._level == null) {
                var202 = null;
            } else {
                var202 = this._level.map;
            }
            var202.removeSpot(14, this.cx + 2, ty + 1);
        }
        if (v) {
            var var211: LevelMap;
            if (this._level == null) {
                var211 = null;
            } else {
                var211 = this._level.map;
            }
            var211.addSpot(15, this.cx - 2, ty + 2);
        } else {
            var var222: LevelMap;
            if (this._level == null) {
                var222 = null;
            } else {
                var222 = this._level.map;
            }
            var222.removeSpot(15, this.cx - 2, ty + 2);
        }
        if (v) {
            var var231: LevelMap;
            if (this._level == null) {
                var231 = null;
            } else {
                var231 = this._level.map;
            }
            var231.addSpot(14, this.cx + 2, ty + 2);
        } else {
            var var242: LevelMap;
            if (this._level == null) {
                var242 = null;
            } else {
                var242 = this._level.map;
            }
            var242.removeSpot(14, this.cx + 2, ty + 2);
        }
    }

    public override function tryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Bool {
        super.tryToPreventDeath(a, prevLife);
        super.setAction(en.mob.boss.giant.GHAction.GH_Grounded);
        var var20: Int = this.superCharges - 1;
        this.superCharges = (var20 < 0 ? 0 : var20);
        this.giant.updateSuperCharges(this.right, this.superCharges);
        for (hand in this.giant.hands) {
            if (hand != this && hand.curAction != en.mob.boss.giant.GHAction.GH_ChargeSuper) {
                hand.resetAction();
            }
        }
        var var17: en.mob.boss.giant.Hand;
        if (this.right) {
            var17 = this.giant.leftHand;
        } else {
            var17 = this.giant.rightHand;
        }
        var17.setAffectS(5, 99999.0);
        return false;
    }

    public override function doSuperCharge(inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, atk: tool.skill.OldMobSkill): Void {
        this.superCharges++;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(20971520, inf.lockAiAfter * this.cd.baseFps, false);
        this.delayer.addS("resetAction", this.resetAction, inf.lockAiAfter);
        this.giant.updateSuperCharges(this.right, this.superCharges);
        atk.playReleaseSfx(null, null, false, 0.0, null);
    }

    public override function doBulletHell(inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, atk: tool.skill.OldMobSkill): Void {
        this.superCharges = 0;
        this.giant.updateSuperCharges(this.right, this.superCharges);
        super.doBulletHell(inf, atk);
    }

    public override function doStompHell(inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, atk: tool.skill.OldMobSkill): Void {
        super.stopMove();
        this.superCharges = 0;
        this.giant.updateSuperCharges(this.right, this.superCharges);
        this.consecutiveStompCount = en.mob.boss.giant.Hand.N_CONSECUTIVE_STOMPS;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(142606336, 99999.0 * this.cd.baseFps, false);
    }

    public override function startAction(action: en.mob.boss.giant.GHAction): Void {
        switch (action) {
            case GH_Grounded:
                this.giant.onHandGrounded(this);
            case GH_Stomp:
                var cd2: tool.Cooldown = this.cd;
                cd2._setF(1088421888, 99999.0 * this.cd.baseFps, false);
            case GH_ShootGrid:
                if (this.laserViseOnlyOnNextShoot) {
                    var var16: en.mob.boss.giant.Hand;
                    if (this.right) {
                        var16 = this.giant.leftHand;
                    } else {
                        var16 = this.giant.rightHand;
                    }
                    var16.lockAiS(3.0);
                }
            default:
        }
        super.startAction(action);
    }

    public override function onStompTrackReach(): Void {
        var oldSkill: OldSkill = super.getOldSkill("stomp");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "stomp";
        }
        Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(1088421888);
    }

    public override function interruptSkills(): Void {
        var shouldInterruptOtherHand: Bool = false;
        if (this.curAction == en.mob.boss.giant.GHAction.GH_DoubleStomp) {
            var var6: en.mob.boss.giant.Hand;
            if (this.right) {
                var6 = this.giant.leftHand;
            } else {
                var6 = this.giant.rightHand;
            }
            if (var6.oldSkills != null) {
                var var12: en.mob.boss.giant.Hand;
                if (this.right) {
                    var12 = this.giant.leftHand;
                } else {
                    var12 = this.giant.rightHand;
                }
                if (var12.curAction == en.mob.boss.giant.GHAction.GH_DoubleStomp) {
                    shouldInterruptOtherHand = true;
                }
            }
        }
        super.interruptSkills();
        if (shouldInterruptOtherHand) {
            var var19: en.mob.boss.giant.Hand;
            if (this.right) {
                var19 = this.giant.leftHand;
            } else {
                var19 = this.giant.rightHand;
            }
            var19.interruptSkills();
        }
    }

    public override function getCLID(): Int {
        return en.mob.boss.giant.Hand.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var superCharges2: Int = this.superCharges;
        if (superCharges2 >= 0 && superCharges2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = superCharges2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), superCharges2);
            @:privateAccess out4.pos += 4;
        }
        var consecutiveStompCount2: Int = this.consecutiveStompCount;
        if (consecutiveStompCount2 >= 0 && consecutiveStompCount2 < 128) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out5.b);
            var pos4: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos4 + 1;
            b4[pos4] = consecutiveStompCount2;
        } else {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = 128;
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
                (@:privateAccess out7.__expand(0));
            }
            (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), consecutiveStompCount2);
            @:privateAccess out7.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("superCharges");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("consecutiveStompCount");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.boss.giant.Hand.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var var9: Int = __ctx.input.get(__ctx.inPos++);
        if (var9 == 128) {
            var9 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.superCharges = var9;
        var var20: Int = __ctx.input.get(__ctx.inPos++);
        if (var20 == 128) {
            var20 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.consecutiveStompCount = var20;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.giant.Hand.__eclids;
    }

    public static function __anon_30279(f: __ClosureCtx_14185): Void {
        (switch (f) { case __ClosureCtx_14185.Ctx(__param, _, _, _): __param; })((switch (f) { case __ClosureCtx_14185.Ctx(_, __param, _, _): __param; }), (switch (f) { case __ClosureCtx_14185.Ctx(_, _, __param, _): __param; }), (switch (f) { case __ClosureCtx_14185.Ctx(_, _, _, __param): __param; }));
    }

    public static function __anon_30280(f: __ClosureCtx_14185): Void {
        (switch (f) { case __ClosureCtx_14185.Ctx(__param, _, _, _): __param; })((switch (f) { case __ClosureCtx_14185.Ctx(_, __param, _, _): __param; }), (switch (f) { case __ClosureCtx_14185.Ctx(_, _, __param, _): __param; }), (switch (f) { case __ClosureCtx_14185.Ctx(_, _, _, __param): __param; }));
    }

    public static function __anon_30281(f: __ClosureCtx_14185): Void {
        (switch (f) { case __ClosureCtx_14185.Ctx(__param, _, _, _): __param; })((switch (f) { case __ClosureCtx_14185.Ctx(_, __param, _, _): __param; }), (switch (f) { case __ClosureCtx_14185.Ctx(_, _, __param, _): __param; }), (switch (f) { case __ClosureCtx_14185.Ctx(_, _, _, __param): __param; }));
    }
}

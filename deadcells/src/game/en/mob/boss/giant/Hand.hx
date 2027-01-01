// This file has been completely decompiled.
package en.mob.boss.giant;

import tool.skill.OldSkill;
import level.LevelMap;
import libs.RandDeck;

class Hand extends en.mob.boss.giant.HandBase {
    public static var actionDeck1: RandDeck<en.mob.boss.giant.GHAction>;
    public static var actionDeck2: RandDeck<en.mob.boss.giant.GHAction>;
    public static var lastAction: en.mob.boss.giant.GHAction;
    public static var N_CONSECUTIVE_STOMPS: Int = 6;
    @:generated public static var __eclids: Array<Int> = [28913, 44164, 32068, 38538];

    @:s public var superCharges: Int;
    @:s public var consecutiveStompCount: Int;

    public function new(giant: en.mob.boss.Giant, right: Bool, damageTier: Int, lifeTier: Int) {
        super(giant, right, damageTier, lifeTier);
        this.superCharges = 0;
        this.consecutiveStompCount = 0;
    }

    @:generated public static function create(giant: en.mob.boss.Giant, right: Bool, damageTier: Int, lifeTier: Int): en.mob.boss.giant.Hand {
        var e: en.mob.boss.giant.Hand = new en.mob.boss.giant.Hand(giant, right, damageTier, lifeTier);
        tool.EntityHelper.EntityInit.spawn(e);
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
        var leftHand: en.mob.boss.giant.Hand;
        if (super.canChoose()) {
            if (this.right) {
                leftHand = this.giant.leftHand;
            } else {
                leftHand = this.giant.rightHand;
            }
        } else {
            return false;
        }
        return leftHand.curAction == en.mob.boss.giant.GHAction.GH_Idle;
    }

    public override function canChooseAction(newAction: en.mob.boss.giant.GHAction): Bool {
        var flag: Bool;
        if (super.canChooseAction(newAction) && newAction != en.mob.boss.giant.Hand.lastAction) {
            flag = en.mob.boss.giant.Hand.lastAction == en.mob.boss.giant.GHAction.GH_DoubleStomp && newAction == en.mob.boss.giant.GHAction.GH_ShootGrid;
        } else {
            return false;
        }
        return !flag;
    }

    public override function onRecover(): Void {
        this.setCollisions(false);
        var leftHand: en.mob.boss.giant.Hand = (this.right ? this.giant.leftHand : this.giant.rightHand);
        leftHand.removeAllAffects(5);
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
                var gH_StompHell: en.mob.boss.giant.GHAction = (this.right ? en.mob.boss.giant.GHAction.GH_StompHell : en.mob.boss.giant.GHAction.GH_BulletHell);
                newAction = gH_StompHell;
            } else {
                var actionDeck: RandDeck<en.mob.boss.giant.GHAction> = (this.giant.handSecondActionDeck() ? en.mob.boss.giant.Hand.actionDeck2 : en.mob.boss.giant.Hand.actionDeck1);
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
                    var canChooseAction: Bool;
                    canChooseAction = this.canChooseAction(newAction);
                    if (!canChooseAction) {
                        newAction = en.mob.boss.giant.GHAction.GH_Idle;
                    }
                }
            }
        }
        if (newAction == en.mob.boss.giant.GHAction.GH_DoubleStomp) {
            var leftHand: en.mob.boss.giant.Hand = (this.right ? this.giant.leftHand : this.giant.rightHand);
            leftHand.setAction(en.mob.boss.giant.GHAction.GH_DoubleStomp);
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
        var flag: Bool;
        if (this._level != null) {
            var levelMap: LevelMap;
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            if (levelMap != null) {
                var levelMap2: LevelMap;
                if (this._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = this._level.map;
                }
                var cx2: Int;
                cx2 = this.cx;
                var belowCy: Int;
                belowCy = this.cy + 1;
                var levelMap3: LevelMap;
                var cx: Int;
                var cy: Int;
                if ((levelMap2.hasColl(cx2, belowCy)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = this._level.map;
                        }
                        cx = this.cx;
                        cy = this.cy;
                        flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag && !this.landed) {
            this.landed = true;
            this.onHandLand();
        }
    }

    public override function updateDoubleStomp(): Void {
        this.hasGravity = false;
        var cx: Int;
        if (this.cd.has("prepareDoubleStomp")) {
            var targetX: Int = (this.giant.combatZoneCXMid + (this.right ? 2 : -2)) * 24;
            var giantCombatZoneCXMid: Int = this.giant.combatZoneCXMid;
            var leftHand: en.mob.boss.giant.Hand = (this.right ? this.giant.leftHand : this.giant.rightHand);
            var otherTargetX: Int = (giantCombatZoneCXMid + (leftHand.right ? 2 : -2)) * 24;
            var xPx: Float = (this.cx + this.xr) * 24.0;
            var yPx: Float = (this.cy + this.yr) * 24.0;
            var value3: Float = (this.giant.combatZoneCYMax - 1 - 5) * 24;
            var inRange: Bool;
            if (Math.sqrt((xPx - targetX) * (xPx - targetX) + (yPx - value3) * (yPx - value3)) < 2.0) {
                var leftHand2: en.mob.boss.giant.Hand = (this.right ? this.giant.leftHand : this.giant.rightHand);
                var leftHandX: Float;
                leftHandX = (leftHand2.cx + leftHand2.xr) * 24.0;
                var leftHand3: en.mob.boss.giant.Hand = (this.right ? this.giant.leftHand : this.giant.rightHand);
                var leftHandY: Float;
                leftHandY = (leftHand3.cy + leftHand3.yr) * 24.0;
                var value6: Float;
                value6 = (this.giant.combatZoneCYMax - 1 - 5) * 24;
                inRange = Math.sqrt((leftHandX - otherTargetX) * (leftHandX - otherTargetX) + (leftHandY - value6) * (leftHandY - value6)) < 2.0;
            } else {
                inRange = false;
            }
            if (inRange) {
                var oldSkill: OldSkill;
                oldSkill = super.getOldSkill("doubleStomp");
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "doubleStomp";
                }
                Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                var leftHand4: en.mob.boss.giant.Hand = (this.right ? this.giant.leftHand : this.giant.rightHand);
                var oldSkill2: OldSkill;
                oldSkill2 = leftHand4.getOldSkill("doubleStomp");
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
        if (this.cd.has("doubleStomping")) {
            var inf: Rows.MobSkillRow = super.getOldSkillInfos("doubleStomp");
            this.dy += cast(inf.props.speed, Float);
            if ((this.cy + this.yr) * 24.0 >= (this.giant.combatZoneCYMax - 1 + 1) * 24) {
                var keepGoing: Bool;
                keepGoing = true;
                var dir: Int;
                dir = (this.right ? 1 : -1);
                for (d in 0...this.giant.combatZoneCWid + 2) {
                    cx = this.cx + -dir * 2 + d * dir;
                    if (keepGoing && (this._level == null ? null : this._level.map).hasColl(cx, this.giant.combatZoneCYMax - 1 + 1) && !(this._level == null ? null : this._level.map).hasColl(cx, this.giant.combatZoneCYMax - 1)) {
                        var f2 = this.shockWaveHit;
                        var x = (cx + 0.5) * 24.0;
                        var y: Float = (this.giant.combatZoneCYMax - 1 + 1) * 24;
                        var power = inf.props.power2;
                        var f: Void->Void = () -> f2(x, y, power);
                        this.delayer.addS(null, f, d * 0.05);
                    } else {
                        keepGoing = true;
                    }
                }
                this._level.viewport.shakeS(0.0, 3.0, 2.0);
                this._level.viewport.bumpAng(1.57, 6.0);
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                cd2.unset("doubleStomping");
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
                    Std.downcast(oldSkill3, tool.skill.OldMobSkill).playHitSfx(null, null);
                }
            }
        }
    }

    public override function updateStompHell(): Void {
        this.hasGravity = false;
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("stompHell");
        if (this.cd.has("hellStomping")) {
            if (this.cd.has("stomping")) {
                this.dy += cast(inf.props.speed, Float);
                if ((this.cy + this.yr) * 24.0 >= (this.giant.combatZoneCYMax - 1 + 1) * 24) {
                    var keepLeft = true;
                    var keepRight = true;
                    for (d in 0...this.giant.combatZoneCWid) {
                        var cxL = this.cx + d * -1;
                        var cxR = this.cx + d;
                        if (keepLeft && (this._level == null ? null : this._level.map).hasColl(cxL, this.giant.combatZoneCYMax - 1 + 1) && !(this._level == null ? null : this._level.map).hasColl(cxL, this.giant.combatZoneCYMax - 1)) {
                            var f2 = this.shockWaveHit;
                            var x = (cxL + 0.5) * 24.0;
                            var y: Float = (this.giant.combatZoneCYMax - 1 + 1) * 24;
                            var power = inf.props.power2;
                            var f: Void->Void = () -> f2(x, y, power);
                            this.delayer.addS(null, f, d * 0.05);
                        } else {
                            keepLeft = false;
                        }
                        if (keepRight && (this._level == null ? null : this._level.map).hasColl(cxR, this.giant.combatZoneCYMax - 1 + 1) && !(this._level == null ? null : this._level.map).hasColl(cxR, this.giant.combatZoneCYMax - 1)) {
                            var f = this.shockWaveHit;
                            var x = (cxR + 0.5) * 24.0;
                            var y: Float = (this.giant.combatZoneCYMax - 1 + 1) * 24;
                            var power = inf.props.power2;
                            var f2: Void->Void = () -> f(x, y, power);
                            this.delayer.addS(null, f2, d * 0.05);
                        } else {
                            keepRight = true;
                        }
                    }
                    this._level.viewport.shakeS(0.0, 1.5, 1.0);
                    this._level.viewport.bumpAng(1.57, 2.0);
                    var oldSkill: OldSkill = super.getOldSkill("stomp");
                    if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "stomp";
                    }
                    Std.downcast(oldSkill, tool.skill.OldMobSkill).playHitSfx(null, null);
                    var cd2: tool.Cooldown;
                    cd2 = this.cd;
                    cd2.unset("stomping");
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
                    var xPx: Float;
                    xPx = (this.cx + this.xr) * 24.0;
                    var yPx: Float;
                    yPx = (this.cy + this.yr) * 24.0;
                    var value3: Float;
                    value3 = (this.giant.combatZoneCYMax - 1 - 8) * 24;
                    if (Math.sqrt((xPx - targetX) * (xPx - targetX) + (yPx - value3) * (yPx - value3)) < 2.0) {
                        var cd3: tool.Cooldown;
                        cd3 = this.cd;
                        cd3.setF("stomping", 99999.0 * this.cd.baseFps, false);
                    }
                } else {
                    super.lockAiS(inf.lockAiAfter);
                    this.delayer.addS("resetAction", this.resetAction, inf.lockAiAfter);
                    var cd4: tool.Cooldown;
                    cd4 = this.cd;
                    cd4.unset("hellStomping");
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
        var leftHand: en.mob.boss.giant.Hand = (this.right ? this.giant.leftHand : this.giant.rightHand);
        var dist: Float = (idleX - (leftHand.cx + leftHand.xr) * 24.0) * (this.right ? 1 : -1);
        if (dist < minDist) {
            var leftHand2: en.mob.boss.giant.Hand = (this.right ? this.giant.leftHand : this.giant.rightHand);
            super.moveTo((leftHand2.cx + leftHand2.xr) * 24.0 + minDist * (this.right ? 1 : -1), this.get_idleY(), 0.25, null);
        } else {
            super.moveTo(this.get_idleX(), this.get_idleY(), 0.25, null);
        }
    }

    public function setCollisions(v: Bool): Void {
        var tx: Int = this.groundedCX - 2;
        var ty: Int = this.giant.combatZoneCYMax - 1 - 4;
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var c: Int = levelMap.collisions[tx + ty * levelMap.wid];
        var c2: Int = c | 4 | 32 | 8;
        c2 = (v ? c2 | 2 : c2 & -3);
        if (v) {
            c2 = c2 | 1;
            c = c2;
        } else {
            c2 = c2 & -2;
            c = c2;
        }
        var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
        levelMap2.collisions[tx + ty * levelMap2.wid] = c;
        var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
        c = levelMap3.collisions[tx + 1 + ty * levelMap3.wid];
        c2 = c | 4 | 32 | 8;
        c2 = (v ? c2 | 2 : c2 & -3);
        if (v) {
            c2 = c2 | 1;
            c = c2;
        } else {
            c2 = c2 & -2;
            c = c2;
        }
        var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
        levelMap4.collisions[tx + 1 + ty * levelMap4.wid] = c;
        var levelMap5: LevelMap = (this._level == null ? null : this._level.map);
        c = levelMap5.collisions[tx + 2 + ty * levelMap5.wid];
        c2 = c | 4 | 32 | 8;
        c2 = (v ? c2 | 2 : c2 & -3);
        if (v) {
            c2 = c2 | 1;
            c = c2;
        } else {
            c2 = c2 & -2;
            c = c2;
        }
        var levelMap6: LevelMap = (this._level == null ? null : this._level.map);
        levelMap6.collisions[tx + 2 + ty * levelMap6.wid] = c;
        var levelMap7: LevelMap = (this._level == null ? null : this._level.map);
        c = levelMap7.collisions[tx + 3 + ty * levelMap7.wid];
        c2 = c | 4 | 32 | 8;
        c2 = (v ? c2 | 2 : c2 & -3);
        if (v) {
            c2 = c2 | 1;
            c = c2;
        } else {
            c2 = c2 & -2;
            c = c2;
        }
        var levelMap8: LevelMap = (this._level == null ? null : this._level.map);
        levelMap8.collisions[tx + 3 + ty * levelMap8.wid] = c;
        if (v) {
            var levelMap9: LevelMap = (this._level == null ? null : this._level.map);
            levelMap9.addSpot(15, this.cx - 2, ty);
        } else {
            var levelMap10: LevelMap = (this._level == null ? null : this._level.map);
            levelMap10.removeSpot(15, this.cx - 2, ty);
        }
        if (v) {
            var levelMap11: LevelMap = (this._level == null ? null : this._level.map);
            levelMap11.addSpot(14, this.cx + 2, ty);
        } else {
            var levelMap12: LevelMap = (this._level == null ? null : this._level.map);
            levelMap12.removeSpot(14, this.cx + 2, ty);
        }
        if (v) {
            var levelMap13: LevelMap = (this._level == null ? null : this._level.map);
            levelMap13.addSpot(15, this.cx - 2, ty + 1);
        } else {
            var levelMap14: LevelMap = (this._level == null ? null : this._level.map);
            levelMap14.removeSpot(15, this.cx - 2, ty + 1);
        }
        if (v) {
            var levelMap15: LevelMap = (this._level == null ? null : this._level.map);
            levelMap15.addSpot(14, this.cx + 2, ty + 1);
        } else {
            var levelMap16: LevelMap = (this._level == null ? null : this._level.map);
            levelMap16.removeSpot(14, this.cx + 2, ty + 1);
        }
        if (v) {
            var levelMap17: LevelMap = (this._level == null ? null : this._level.map);
            levelMap17.addSpot(15, this.cx - 2, ty + 2);
        } else {
            var levelMap18: LevelMap = (this._level == null ? null : this._level.map);
            levelMap18.removeSpot(15, this.cx - 2, ty + 2);
        }
        if (v) {
            var levelMap19: LevelMap = (this._level == null ? null : this._level.map);
            levelMap19.addSpot(14, this.cx + 2, ty + 2);
        } else {
            var levelMap20: LevelMap = (this._level == null ? null : this._level.map);
            levelMap20.removeSpot(14, this.cx + 2, ty + 2);
        }
    }

    public override function tryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Bool {
        super.tryToPreventDeath(a, prevLife);
        super.setAction(en.mob.boss.giant.GHAction.GH_Grounded);
        var prevSuperCharges: Int = this.superCharges - 1;
        this.superCharges = (prevSuperCharges < 0 ? 0 : prevSuperCharges);
        this.giant.updateSuperCharges(this.right, this.superCharges);
        for (hand in this.giant.hands) {
            if (hand != this && hand.curAction != en.mob.boss.giant.GHAction.GH_ChargeSuper) {
                hand.resetAction();
            }
        }
        var leftHand: en.mob.boss.giant.Hand = (this.right ? this.giant.leftHand : this.giant.rightHand);
        leftHand.setAffectS(5, 99999.0);
        return false;
    }

    public override function doSuperCharge(inf: Rows.MobSkillRow, atk: tool.skill.OldMobSkill): Void {
        this.superCharges++;
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("superCharged", inf.lockAiAfter * this.cd.baseFps, false);
        this.delayer.addS("resetAction", this.resetAction, inf.lockAiAfter);
        this.giant.updateSuperCharges(this.right, this.superCharges);
        atk.playReleaseSfx(null, null);
    }

    public override function doBulletHell(inf: Rows.MobSkillRow, atk: tool.skill.OldMobSkill): Void {
        this.superCharges = 0;
        this.giant.updateSuperCharges(this.right, this.superCharges);
        super.doBulletHell(inf, atk);
    }

    public override function doStompHell(inf: Rows.MobSkillRow, atk: tool.skill.OldMobSkill): Void {
        super.stopMove();
        this.superCharges = 0;
        this.giant.updateSuperCharges(this.right, this.superCharges);
        this.consecutiveStompCount = en.mob.boss.giant.Hand.N_CONSECUTIVE_STOMPS;
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("hellStomping", 99999.0 * this.cd.baseFps, false);
    }

    public override function startAction(action: en.mob.boss.giant.GHAction): Void {
        switch (action) {
            case GH_Grounded:
                this.giant.onHandGrounded(this);
            case GH_Stomp:
                var cd2: tool.Cooldown = this.cd;
                cd2.setF("track", 99999.0 * this.cd.baseFps, false);
            case GH_ShootGrid:
                if (this.laserViseOnlyOnNextShoot) {
                    var leftHand: en.mob.boss.giant.Hand = (this.right ? this.giant.leftHand : this.giant.rightHand);
                    leftHand.lockAiS(3.0);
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
        cd2.unset("track");
    }

    public override function interruptSkills(): Void {
        var shouldInterruptOtherHand: Bool = false;
        if (this.curAction == en.mob.boss.giant.GHAction.GH_DoubleStomp) {
            var leftHand: en.mob.boss.giant.Hand = (this.right ? this.giant.leftHand : this.giant.rightHand);
            if (leftHand.oldSkills != null) {
                var leftHand2: en.mob.boss.giant.Hand = (this.right ? this.giant.leftHand : this.giant.rightHand);
                if (leftHand2.curAction == en.mob.boss.giant.GHAction.GH_DoubleStomp) {
                    shouldInterruptOtherHand = true;
                }
            }
        }
        super.interruptSkills();
        if (shouldInterruptOtherHand) {
            var leftHand3: en.mob.boss.giant.Hand = (this.right ? this.giant.leftHand : this.giant.rightHand);
            leftHand3.interruptSkills();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.giant.Hand.__eclids;
    }
}

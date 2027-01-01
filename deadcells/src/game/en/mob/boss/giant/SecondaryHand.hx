// This file has been completely decompiled.
package en.mob.boss.giant;

import tool.skill.OldSkill;
import libs.RandDeck;

class SecondaryHand extends en.mob.boss.giant.HandBase {
    @:generated public static function create(giant: en.mob.boss.Giant, right: Bool, damageTier: Int, lifeTier: Int): en.mob.boss.giant.SecondaryHand {
        var e: en.mob.boss.giant.SecondaryHand = new en.mob.boss.giant.SecondaryHand(giant, right, damageTier, lifeTier);
        tool.EntityHelper.EntityInit.spawn(e);
    }

    public function new(giant: en.mob.boss.Giant, right: Bool, damageTier: Int, lifeTier: Int) {
        super(giant, right, damageTier, lifeTier);
    }

    @:generated public static var __eclids: Array<Int> = [43595, 44164, 32068, 38538];

    public override function get_idleX(): Float {
        return (this.giant.combatZoneCXMid + 0.5 + (this.right ? 12 : -12)) * 24.0;
    }

    public override function get_idleY(): Float {
        return (this.giant.combatZoneCYMax - 1 - 5) * 24;
    }

    public override function getShootY(): Float {
        return (this.giant.combatZoneCYMax - 1 + 1) * 24 - 72.0;
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.arm.angleLeft = -this.arm.angleLeft;
        this.arm.angleMid = -this.arm.angleMid;
        this.arm.angleRight = -this.arm.angleRight;
    }

    public override function initGridPatterns(): Void {
        super.initGridPatterns();
        this.shootGridPatterns.push(new en.mob.boss.giant.HandBase.ShootGridPattern([0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1], 13, 5));
    }

    public override function canChoose(): Bool {
        var leftHand: en.mob.boss.giant.Hand;
        if (super.canChoose() && !this.giant.isOneHandGrounded()) {
            if (this.right) {
                leftHand = this.giant.leftHand;
            } else {
                leftHand = this.giant.rightHand;
            }
        } else {
            return false;
        }
        return leftHand.curAction != en.mob.boss.giant.GHAction.GH_Idle;
    }

    public override function canChooseAction(newAction: en.mob.boss.giant.GHAction): Bool {
        if (super.canChooseAction(newAction)) {
            var rightHand: en.mob.boss.giant.Hand;
            if (newAction == en.mob.boss.giant.GHAction.GH_ChargeSuper) {
                if (this.right) {
                    rightHand = this.giant.rightHand;
                } else {
                    rightHand = this.giant.leftHand;
                }
            } else {
                return true;
            }
            var superCharges: Int = rightHand.getSuperCharges();
            var rightHand2: en.mob.boss.giant.Hand;
            if (superCharges < 3) {
                if (this.right) {
                    rightHand2 = this.giant.rightHand;
                } else {
                    rightHand2 = this.giant.leftHand;
                }
            } else {
                return false;
            }
            return rightHand2.curAction != en.mob.boss.giant.GHAction.GH_ChargeSuper;
        }
        return false;
    }

    public override function doSuperCharge(inf: Rows.MobSkillRow, atk: tool.skill.OldMobSkill): Void {
        var rightHand: en.mob.boss.giant.Hand;
        if (this.right) {
            rightHand = this.giant.rightHand;
        } else {
            rightHand = this.giant.leftHand;
        }
        var charges: Int = rightHand.increaseSuperCharge();
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("superCharged", inf.lockAiAfter * this.cd.baseFps, false);
        this.delayer.addS("resetAction", this.resetAction, inf.lockAiAfter);
        this.giant.updateSuperCharges(this.right, charges);
        atk.playReleaseSfx(null, null);
    }

    public override function doBulletHell(inf: Rows.MobSkillRow, atk: tool.skill.OldMobSkill): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("bulletHell", inf.lockAiAfter * this.cd.baseFps, false);
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
        var nbullets: Int = 12;
        var offset: Float = Math.PI * 2.0 * 0.5 / nbullets;
        this.delayer.addS("shootBall", () -> this.bulletHellWave(nbullets, offset * (0 % 2 == 0 ? 1 : 0), cast(inf.props.speed, Float), a), 0.0);
        this.delayer.addS("shootBall", () -> this.bulletHellWave(nbullets, offset * (1 % 2 == 0 ? 1 : 0), cast(inf.props.speed, Float), a), 0.33);
        this.delayer.addS("shootBall", () -> this.bulletHellWave(nbullets, offset * (2 % 2 == 0 ? 1 : 0), cast(inf.props.speed, Float), a), 0.66);
        this.delayer.addS("shootBall", () -> this.bulletHellWave(nbullets, offset * (3 % 2 == 0 ? 1 : 0), cast(inf.props.speed, Float), a), 0.99);
        this.delayer.addS("resetAction", this.resetAction, inf.lockAiAfter);
    }

    public override function addToBody(body: h2d.Layers): Void {
        this.arm.addToBody(body, true);
        this.arm.hide();
        body.addChildAt(this.spr, 20);
        body.addChildAt(this.overFx, 21);
        body.addChildAt(this.glowFx, 21);
    }

    public override function tryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Bool {
        super.tryToPreventDeath(a, prevLife);
        super.moveTo(this.get_idleX(), this.get_idleY(), 0.5, null);
        this.delayer.addS(null, () -> this.setAction(en.mob.boss.giant.GHAction.GH_Grounded), 0.5);
        return false;
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "track") {
            var oldSkill: OldSkill = super.getOldSkill("stomp");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "stomp";
            }
            Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
        }
    }

    public override function startAction(action: en.mob.boss.giant.GHAction): Void {
        super.startAction(action);
        switch (action) {
            case GH_Grounded:
                this.delayer.addS("resetAction", this.resetAction, 8.0);
            case GH_Stomp:
                var cd2: tool.Cooldown = this.cd;
                cd2.setF("track", 2.0 * this.cd.baseFps, false);
            default:
        }
    }

    public override function chooseAction(): en.mob.boss.giant.GHAction {
        var newAction: en.mob.boss.giant.GHAction = en.mob.boss.giant.GHAction.GH_Idle;
        var nextActionDeck: RandDeck<en.mob.boss.giant.GHAction> = new RandDeck(null);
        var leftHand: en.mob.boss.giant.Hand = (this.right ? this.giant.leftHand : this.giant.rightHand);
        var enumIndex: Int = Type.enumIndex(leftHand.curAction);
        switch (enumIndex) {
            case 2:
                nextActionDeck.push(en.mob.boss.giant.GHAction.GH_ShootGrid, 2);
                nextActionDeck.push(en.mob.boss.giant.GHAction.GH_Stomp, 3);
                nextActionDeck.push(en.mob.boss.giant.GHAction.GH_Swipe, 2);
                nextActionDeck.push(en.mob.boss.giant.GHAction.GH_ChargeSuper);
            case 3:
                nextActionDeck.push(en.mob.boss.giant.GHAction.GH_ShootGrid);
            case 4:
                nextActionDeck.push(en.mob.boss.giant.GHAction.GH_ShootGrid, 2);
                nextActionDeck.push(en.mob.boss.giant.GHAction.GH_Stomp, 3);
                nextActionDeck.push(en.mob.boss.giant.GHAction.GH_ChargeSuper);
            case 5:
                nextActionDeck.push(en.mob.boss.giant.GHAction.GH_ShootGrid, 3);
                nextActionDeck.push(en.mob.boss.giant.GHAction.GH_Stomp, 3);
                nextActionDeck.push(en.mob.boss.giant.GHAction.GH_ChargeSuper);
            case 6:
                nextActionDeck.push(en.mob.boss.giant.GHAction.GH_ShootGrid, 1);
                nextActionDeck.push(en.mob.boss.giant.GHAction.GH_Stomp, 2);
                nextActionDeck.push(en.mob.boss.giant.GHAction.GH_Swipe, 3);
            case 7:
                nextActionDeck.push(en.mob.boss.giant.GHAction.GH_ShootGrid);
            case 8:
        }
        if (nextActionDeck.size > 0) {
            nextActionDeck.shuffle();
            var nextAction: en.mob.boss.giant.GHAction = nextActionDeck.pop();
            var i: Int = 1;
            while (!this.canChooseAction(nextAction)) {
                if (i >= nextActionDeck.size) {
                    break;
                }
                newAction = nextActionDeck.pop();
                i++;
            }
            if (this.canChooseAction(nextAction)) {
                newAction = nextAction;
            }
        }
        super.setAction(newAction);
        return newAction;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.giant.SecondaryHand.__eclids;
    }
}

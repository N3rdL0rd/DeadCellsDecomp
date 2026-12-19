// This file has been completely decompiled.
package en.mob.boss.giant;

import tool.skill.OldSkill;
import libs.RandDeck;
class SecondaryHand extends en.mob.boss.giant.HandBase {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.boss.giant.SecondaryHand);
    public static function create(giant: en.mob.boss.Giant, right: Bool, damageTier: Int, lifeTier: Int): en.mob.boss.giant.SecondaryHand {
        var e: en.mob.boss.giant.SecondaryHand = new en.mob.boss.giant.SecondaryHand(giant, right, damageTier, lifeTier);
        e.init();
        return e;
    }

    public function new(giant: en.mob.boss.Giant, right: Bool, damageTier: Int, lifeTier: Int) {
        super(giant, right, damageTier, lifeTier);
    }

    public static var __eclids: Array<Int> = [43595, 44164, 32068, 38538];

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
        var var4: en.mob.boss.giant.Hand;
        if (super.canChoose() && !this.giant.isOneHandGrounded()) {
            if (this.right) {
                var4 = this.giant.leftHand;
            } else {
                var4 = this.giant.rightHand;
            }
        } else {
            return false;
        }
        return var4.curAction != en.mob.boss.giant.GHAction.GH_Idle;
    }

    public override function canChooseAction(newAction: en.mob.boss.giant.GHAction): Bool {
        if (super.canChooseAction(newAction)) {
            var var6: en.mob.boss.giant.Hand;
            if (newAction == en.mob.boss.giant.GHAction.GH_ChargeSuper) {
                if (this.right) {
                    var6 = this.giant.rightHand;
                } else {
                    var6 = this.giant.leftHand;
                }
            } else {
                return true;
            }
            var superCharges: Int = var6.getSuperCharges();
            var var13: en.mob.boss.giant.Hand;
            if (superCharges < 3) {
                if (this.right) {
                    var13 = this.giant.rightHand;
                } else {
                    var13 = this.giant.leftHand;
                }
            } else {
                return false;
            }
            return var13.curAction != en.mob.boss.giant.GHAction.GH_ChargeSuper;
        }
        return false;
    }

    public override function doSuperCharge(inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, atk: tool.skill.OldMobSkill): Void {
        var var4: en.mob.boss.giant.Hand;
        if (this.right) {
            var4 = this.giant.rightHand;
        } else {
            var4 = this.giant.leftHand;
        }
        var charges: Int = var4.increaseSuperCharge();
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(20971520, inf.lockAiAfter * this.cd.baseFps, false);
        this.delayer.addS("resetAction", this.resetAction, inf.lockAiAfter);
        this.giant.updateSuperCharges(this.right, charges);
        atk.playReleaseSfx(null, null, false, 0.0, null);
    }

    public override function doBulletHell(inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, atk: tool.skill.OldMobSkill): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1086324736, inf.lockAiAfter * this.cd.baseFps, false);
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
                cd2._setF(1088421888, 2.0 * this.cd.baseFps, false);
            default:
        }
    }

    public override function chooseAction(): en.mob.boss.giant.GHAction {
        var newAction: en.mob.boss.giant.GHAction = en.mob.boss.giant.GHAction.GH_Idle;
        var nextActionDeck: RandDeck = new RandDeck(null);
        var var8: en.mob.boss.giant.Hand;
        if (this.right) {
            var8 = this.giant.leftHand;
        } else {
            var8 = this.giant.rightHand;
        }
        var var6: Int = Type.enumIndex(var8.curAction);
        switch (var6) {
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

    public override function getCLID(): Int {
        return en.mob.boss.giant.SecondaryHand.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.giant.SecondaryHand.__eclids;
    }
}

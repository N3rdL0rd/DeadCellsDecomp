// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.AnimManager;

class KingScepter extends tool.Weapon {
    public var dashingF: Float;
    public var spinning: Bool;
    public var isFirstSpin: Bool;
    public var spinCount: Int;

    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.reset();
        if (this.owner != null && this.owner.spr != null && this.owner.spr.get_anim() != null) {
            this.owner.spr.get_anim().registerStateAnim("AtkKingScepterSpin", 17, null, () -> this.spinning);
        }
        this.owner.heroSignals.dodgeSignal.add(this.onDodge, null, null, null);
        this.owner.heroSignals.touchSignal.add(this.onOwnerTouch, null, null, null);
        this.owner.heroSignals.touchGroundSignal.add(this.onOwnerTouchGround, null, null, null);
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        tool.atk.AttackUtils.hit(a, e);
    }

    public function onDodge(): Void {
        this.cancelAll();
    }

    public function cancelAll(): Void {
        if (this.spinning) {
            this.stopSpin();
        }
        this.reset();
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.reset();
        this.owner.dy = 0.0;
        this.owner.bdy = 0.0;
        var play: AnimManager = this.owner.spr.get_anim().play("AtkKingScepterLoad", null, null);
        play.play("AtkKingScepterImpact", 1, true);
        play.onEnd(function() { this.owner.spr.get_anim().play("AtkKingScepterLoop", null, null).loop(null); });
        this.owner.bump(this.owner.dir * (cast(super.get_curSkillInf().props.bump, Float) * 0.6), 0.0, null);
        var ownerCd: tool.Cooldown = this.owner.cd;
        ownerCd.setF("contactHit", 0.5 * this.owner.cd.baseFps, false);
        this.owner.ignoreGround = null;
        this.owner.unlockControls();
        this.owner.lockControlsS(0.3);
        tool.OnionSkin.fromEntity(this.owner, null, 16777011, 1.0, 1.0, false);
        this.dashingF = (this.owner.moveBlocked() ? 0.0 : 10.5);
        this.owner._level.fx.dash(this.owner, this.owner.dir, 5202096);
        return false;
    }

    public function reset(): Void {
        this.dashingF = 0.0;
        this.spinning = false;
        this.skills[0].active = true;
        this.isFirstSpin = true;
        this.spinCount = 0;
    }

    public function push(e: Entity): Void {
        e.setAffectS(17, 3.0);
        e.cancelVelocities();
        var ownerDir: Int = this.owner.dir;
        var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
        e.bump(ownerDir * propsBump * 0.1, 0.0, null);
    }

    public function jumpAndStartSpin(e: Entity): Void {
        var ownerCd: tool.Cooldown = this.owner.cd;
        ownerCd.setF("contactHit", 0.5 * this.owner.cd.baseFps, false);
        this.reset();
        this.owner.mainSkillsManager.cancelMainSkills(tool.mainSkills.Dodge);
        this.owner.mainSkillsManager.cancelMainSkills(tool.mainSkills.DiveAttack);
        this.skills[0].active = false;
        this.spinning = true;
        this.spinCount = Std.int(cast(this.itemInf.props.effectCharge, Float));
        this.owner.spr.get_anim().play("AtkKingScepterSpin", null, null).loop(null);
        this.owner.setAffectS(13, 10.0);
        var ownerCd2: tool.Cooldown = this.owner.cd;
        ownerCd2.setF("noVolte", 10.0 * this.owner.cd.baseFps, false);
        this.onOwnerTouch(e);
    }

    public function stopSpin(): Void {
        this.owner.spr.get_anim().stopWithStateAnims();
        this.reset();
        this.owner.removeAllAffects(13);
        var ownerCd: tool.Cooldown = this.owner.cd;
        ownerCd.unset("noVolte");
    }

    public function onOwnerTouchGround(): Void {
        if (this.spinning) {
            this.stopSpin();
        }
    }

    public function onOwnerTouch(e: Entity): Void {
        var flag: Bool;
        if (Std.is(e, en.Mob) && this.owner.isOpponent(e) && e._targetable && e.canBeHitBy(this.owner) && this.spinning && this.spinCount > 0) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            flag = !ownerCd.hasSetF("spinHit" + e.__uid, 0.2 * this.owner.cd.baseFps, false);
        } else {
            flag = false;
        }
        if (flag) {
            super.playHitSfx(null, null);
            this.spinCount--;
            this.owner.dy = 0.0;
            this.owner.bdy = 0.0;
            this.owner.dx *= 0.2;
            tool.OnionSkin.fromEntity(this.owner, null, 16777011, 1.0, 1.0, false);
            this.owner.bump(0.0, cast(this.itemInf.props.bump, Float), null);
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
            if (this.isFirstSpin == false) {
                a.addTag(7);
            }
            a.setTag(2, this.isFirstSpin == false);
            tool.atk.AttackUtils.hit(a, e);
            this.isFirstSpin = false;
            if (this.spinCount <= 0) {
                this.stopSpin();
            }
        }
    }

    public function checkHit(e: Entity): Void {
        var distSq: Float;
        var a: tool.atk.AttackData;
        var flag: Bool;
        if (e.canBeHitBy(this.owner)) {
            var owner2: en.Hero = this.owner;
            if (e == null) {
                flag = false;
            } else {
                if (e == null) {
                    distSq = 99999.0;
                } else {
                    var ownerX: Float = (owner2.cx + owner2.xr) * 24.0;
                    var ownerCenterY: Float = (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5;
                    var eX: Float = (e.cx + e.xr) * 24.0;
                    var eCenterY: Float = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                    distSq = (ownerX - eX) * (ownerX - eX) + (ownerCenterY - eCenterY) * (ownerCenterY - eCenterY);
                }
                flag = distSq <= (owner2.radius + e.radius) * (owner2.radius + e.radius);
            }
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (flag) {
            flag2 = this.owner.sightCheck(e);
        } else {
            flag2 = false;
        }
        if (flag2) {
            this.push(e);
            if (Std.is(e, en.Interactive)) {
                a = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                tool.atk.AttackUtils.hit(a, e);
            } else {
                var ownerCd: tool.Cooldown = this.owner.cd;
                if (!ownerCd.hasSetF("dashHit" + e.__uid, 0.2 * this.owner.cd.baseFps, false)) {
                    this.jumpAndStartSpin(e);
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (pr.Game.ME != null && pr.Game.ME.hasCinematic()) {
            this.cancelAll();
        }
        if (this.owner.cd.has("cliffClimbing") || this.owner.moveBlocked()) {
            this.cancelAll();
        }
        if (this.spinning) {
            this.owner.setAffectS(63, 0.5);
            var owner2: en.Hero = this.owner;
            owner2.dy *= cast(this.itemInf.props.speed, Float);
        }
        if (this.spinning && !this.cd.hasSetF("spinFx", cast(this.itemInf.props.tick, Float) * this.cd.baseFps, false)) {
            if (this.item.hasAffix("SpinToWin")) {
                this.owner.setAffectS(5, cast(this.itemInf.props.tick, Float) * 2.0);
            }
            this.owner._level.fx.playWeaponFx(this.owner, "fxKingScepterSpin", cast 1, null, null, null);
        }
        if (this.dashingF > 0.0) {
            var owner3: en.Hero = this.owner;
            var e: tool.Team.TeamIterator;
            if (owner3._team == null) {
                e = null;
            } else {
                var team: tool.Team = owner3._team;
                e = team.opponentsIterator.reset(team);
            }
            while (e.hasNext()) {
                var e2: Entity = e.next();
                this.checkHit(e2);
            }
            this.dashingF -= 1.0;
            if (this.dashingF <= 0.0) {
                this.dashingF = 0.0;
                if (!this.owner.isChargingSkill() && this.spinning == false) {
                    this.owner.spr.get_anim().stopWithStateAnims();
                }
            }
        }
    }

    public override function dispose(): Void {
        if (this.owner != null && this.owner.spr != null && this.owner.spr.get_anim() != null) {
            this.owner.spr.get_anim().removeStateAnim("AtkKingScepterSpin", 17);
        }
        super.dispose();
        this.owner.heroSignals.dodgeSignal.remove(this.onDodge);
        this.owner.heroSignals.touchSignal.remove(this.onOwnerTouch);
        this.owner.heroSignals.touchGroundSignal.remove(this.onOwnerTouchGround);
    }
}

// This file has been completely decompiled.
package tool.weap.bow;

import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class Blowgun extends tool.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function get_shootX(): Float {
        return this.owner.get_headX();
    }

    public override function get_shootY(): Float {
        return this.owner.get_headY();
    }

    public function getAnimRatioFromAng(ang: Float): Float {
        var pi: Float = (this.owner.dir == 1 ? 0.0 : Math.PI);
        var ang2: Float = ang;
        while (ang2 < -3.141592653589793) {
            ang2 += 6.283185307179586;
        }
        while (ang2 > 3.141592653589793) {
            ang2 -= 6.283185307179586;
        }
        var pi2: Float = pi;
        while (pi2 < -3.141592653589793) {
            pi2 += 6.283185307179586;
        }
        while (pi2 > 3.141592653589793) {
            pi2 -= 6.283185307179586;
        }
        var value: Float = ang2 - pi2;
        while (value < -3.141592653589793) {
            value += 6.283185307179586;
        }
        while (value > 3.141592653589793) {
            value -= 6.283185307179586;
        }
        var dist: Float = (value < 0.0 ? -value : value);
        return (ang > 0.0 ? 1 : -1) * dist / Math.PI + 0.5;
    }

    public override function dynOnAttackAnim(cinf2: tool.Weapon.WeaponSkill, cinf: Rows.StrikeRow): Void {
        if (cinf.animId != null) {
            var a: AnimManager = this.owner.spr.get_anim().play(cinf.animId + (this.owner.affects[0].length > 0 ? "Crouch" : ""), null, null);
            var cinfAnimSpd2: Float;
            if (cinf.animSpd != null) {
                var cinfAnimSpd: Float;
                cinfAnimSpd = cast(cinf.animSpd, Float);
                cinfAnimSpd2 = (cinfAnimSpd < 0.0 ? -cinfAnimSpd : cinfAnimSpd);
            } else {
                cinfAnimSpd2 = 1.0;
            }
            if (!a.destroyed && a.stack.length > 0) {
                a.stack[a.stack.length - 1].speed = cinfAnimSpd2;
            }
            if (cinf.animSpd != null && cast(cinf.animSpd, Float) < 0.0) {
                a.reverse();
            }
        }
    }

    public override function onExecute(): Bool {
        super.onExecute();
        super.consumeAmmo();
        var rcase: Float = (cast Const.value0("ShootRange")) * 1.5;
        var owner2: en.Hero = this.owner;
        var th: tool.TargetHelper = owner2._team.get_targetHelper().init(owner2);
        th.removeIf(function(e: Entity): Bool {
            if (Std.is(e, en.inter.Door) || Std.is(e, en.inter.HiddenBlock)) {
                return true;
            }
            var arg0Owner: en.Hero = this.owner;
            var dir: Int = arg0Owner.dir;
            var dir3: Int = (e == null ? arg0Owner.dir : ((e.cx + e.xr) * 24.0 < (arg0Owner.cx + arg0Owner.xr) * 24.0 ? -1 : 1));
            return dir != dir3;
        });
        th.filterByDistance(rcase * 2.0, null, null);
        th.filterUntargetables();
        th.removeBreakables();
        th.filterBySight(null, (null : Null<Int>));
        var value: Null<Float> = 1.6;
        if (value == null) {
            value = 1.0;
        }
        th.closestTo(th.owner, rcase * 2.0, value);
        th.importantMob(2.0);
        th.is(en.Mob, cast 10);
        var t: Entity = th.getBest();
        var ang: Float;
        if (t == null) {
            ang = (this.owner.dir == 1 ? 0.0 : 3.14);
        } else {
            var owner3: en.Hero = this.owner;
            ang = (t == null ? 0.0 : Math.atan2((t.cy + t.yr) * 24.0 - t.hei * 0.5 - owner3.get_shootY(), (t.cx + t.xr) * 24.0 - owner3.get_shootX()));
        }
        var owner4: en.Hero = this.owner;
        var createFromHeroWeapon: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var speed: Null<Float> = this.itemInf.props.speed;
        if (speed == null) {
            speed = 1.0;
        }
        var b: en.Bullet = new en.Bullet(owner4, createFromHeroWeapon, ang, speed, "smallArrow");
        b.init();
        b.shootFromWeapon(this);
        b.maxDist = rcase * 24.0;
        b.tail = en.BulletTail.Line(cast(super.get_curSkillInf().props.color, Int), 0.8, null);
        b.spr.set(null, "blowdart");
        var glowColor: Int = cast(super.get_curSkillInf().glowColor, Int);
        var value2: Null<Float> = cast 2;
        if (value2 == null) {
            value2 = 1.0;
        }
        b.removeAllLights(true);
        b.createLight(glowColor, 1.2 * cast(value2, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
        b.onBulletHit = function(e: Entity, a: tool.atk.AttackData) {
            if (a.isSuccess()) {
                var dotDmg: Float = this.owner.getDoTValue(this.item, this.itemInf.props.dps, e, this);
                e.setAffectS(90, cast(this.itemInf.props.duration, Float), dotDmg, null);
            }
        };
        b.beforeHit = (e, a) -> a.setTag(2, Std.is(e, en.Mob) && this.owner.isBehind(e) && (cast e : en.Mob).canBeBackStabbed());
        this.owner._level.viewport.bumpDir(this.owner.dir, cast 1);
        this.owner._level.fx.sonicShoot(this.owner.get_headX() + Math.cos(ang) * 15.0, this.owner.get_headY() + Math.sin(ang) * 15.0, ang, cast(super.get_curSkillInf().fxProps.fxOuterColor, Int));
        this.owner._level.fx.shoot(this.get_shootX(), this.get_shootY(), ang, cast(super.get_curSkillInf().fxProps.fxInnerColor, Int));
        FlashLight.create(this.owner._level, this.get_shootX(), this.get_shootY(), cast(super.get_curSkillInf().fxProps.fxOuterColor, Int), 48.0, 0.8, null, null);
        super.playReleaseSfx(null, null, (null : Null<Bool>), null, null);
        if (!this.cd.has("executeFromBackpack")) {
            var ratio: Float = this.getAnimRatioFromAng(ang);
            var setPlayRatio: AnimManager = this.owner.spr.get_anim().play("blowgunAtkShoot", null, null).setPlayRatio(ratio);
            if (!setPlayRatio.destroyed && setPlayRatio.stack.length > 0) {
                setPlayRatio.stack[setPlayRatio.stack.length - 1].speed = 0.0;
            }
        }
        return false;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.owner.spr.groupName == "blowgunAtkShoot" && !this.owner.controlsLocked()) {
            this.owner.spr.get_anim().stopWithStateAnims();
        }
    }
}

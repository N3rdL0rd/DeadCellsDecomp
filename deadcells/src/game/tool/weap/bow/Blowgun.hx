// This file has been completely decompiled.
package tool.weap.bow;

import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class Blowgun extends tool.Cooldown.Weapon {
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
        var var3: Float = (this.owner.dir == 1 ? 0.0 : Math.PI);
        var var8: Float = ang;
        while (var8 < -3.141592653589793) {
            var8 += 6.283185307179586;
        }
        while (var8 > 3.141592653589793) {
            var8 -= 6.283185307179586;
        }
        var var19: Float = var3;
        while (var19 < -3.141592653589793) {
            var19 += 6.283185307179586;
        }
        while (var19 > 3.141592653589793) {
            var19 -= 6.283185307179586;
        }
        var var25: Float = var8 - var19;
        while (var25 < -3.141592653589793) {
            var25 += 6.283185307179586;
        }
        while (var25 > 3.141592653589793) {
            var25 -= 6.283185307179586;
        }
        var dist: Float = (var25 < 0.0 ? -var25 : var25);
        return (ang > 0.0 ? 1 : -1) * dist / Math.PI + 0.5;
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: Rows.StrikeRow): Void {
        if (cinf.animId != null) {
            var a: AnimManager = this.owner.spr.get_anim().play(cinf.animId + (this.owner.affects[0].length > 0 ? "Crouch" : ""), null, null);
            var var18: Float;
            if (cinf.animSpd != null) {
                var cinfAnimSpd: Float;
                cinfAnimSpd = cast(cinf.animSpd, Float);
                var18 = (cinfAnimSpd < 0.0 ? -cinfAnimSpd : cinfAnimSpd);
            } else {
                var18 = 1.0;
            }
            if (!a.destroyed && a.stack.length > 0) {
                a.stack[a.stack.length - 1].speed = var18;
            }
            if (cinf.animSpd != null && cast(cinf.animSpd, Float) < 0.0) {
                a.reverse();
            }
        }
    }

    public override function onExecute(): Bool {
        super.onExecute();
        super.consumeAmmo();
        var rcase: Float = (cast 11) * 1.5;
        var owner2: en.Hero = this.owner;
        var th: tool.TargetHelper = owner2._team.get_targetHelper().init(owner2);
        th.removeIf(function(e: Entity): Bool {
            if (Std.is(e, en.inter.Door) || Std.is(e, en.inter.HiddenBlock)) {
                return true;
            }
            var arg0Owner: en.Hero = this.owner;
            var dir2: Int = arg0Owner.dir;
            var var7: Int = (e == null ? arg0Owner.dir : ((e.cx + e.xr) * 24.0 < (arg0Owner.cx + arg0Owner.xr) * 24.0 ? -1 : 1));
            return dir2 != var7;
        });
        th.filterByDistance(rcase * 2.0, null, null);
        th.filterUntargetables();
        th.removeBreakables();
        th.filterBySight(null, (null : Null<Int>));
        var var76: Null<Float> = 1.6;
        if (var76 == null) {
            var76 = 1.0;
        }
        th.closestTo(th.owner, rcase * 2.0, var76);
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
        var createFromHeroWeapon2: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var var108: Null<Float> = this.itemInf.props.speed;
        if (var108 == null) {
            var108 = 1.0;
        }
        var b: en.Bullet = new en.Bullet(owner4, createFromHeroWeapon2, ang, var108, "smallArrow");
        b.init();
        b.shootFromWeapon(this);
        b.maxDist = rcase * 24.0;
        b.tail = en.BulletTail.Line(cast(super.get_curSkillInf().props.color, Int), 0.8, null);
        b.spr.set(null, "blowdart");
        var glowColor2: Int = cast(super.get_curSkillInf().glowColor, Int);
        var var186: Null<Float> = cast 2;
        if (var186 == null) {
            var186 = 1.0;
        }
        b.removeAllLights(true);
        b.createLight(glowColor2, 1.2 * cast(var186, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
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
        if (!this.cd.fastCheck.exists(1522532352)) {
            var ratio: Float = this.getAnimRatioFromAng(ang);
            var setPlayRatio2: AnimManager = this.owner.spr.get_anim().play("blowgunAtkShoot", null, null).setPlayRatio(ratio);
            if (!setPlayRatio2.destroyed && setPlayRatio2.stack.length > 0) {
                setPlayRatio2.stack[setPlayRatio2.stack.length - 1].speed = 0.0;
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

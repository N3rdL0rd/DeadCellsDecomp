// This file has been completely decompiled.
package tool.weap;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class ThrowingKnife extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function get_shootY(): Float {
        var owner: en.Hero = this.owner;
        return (owner.cy + owner.yr) * 24.0 - (this.owner.affects[0].length > 0 ? 24.0 : 33.599999999999994);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        super.consumeAmmo();
        var c: Null<Int> = super.get_curSkillInf().glowColor;
        this.owner._level.viewport.bumpDir(-this.owner.dir, 0.3);
        var rcase: Float = (cast 11) * 0.5;
        var owner2: en.Hero = this.owner;
        var th: tool.TargetHelper = owner2._team.get_targetHelper().init(owner2);
        th.removeIf(function(e: Entity): Bool {
            if (!Std.is(e, en.inter.Door) && !Std.is(e, en.inter.HiddenBlock)) {
                var arg0Owner: en.Hero = this.owner;
                var dir: Int = arg0Owner.dir;
                var dir3: Int = (e == null ? arg0Owner.dir : ((e.cx + e.xr) * 24.0 < (arg0Owner.cx + arg0Owner.xr) * 24.0 ? -1 : 1));
                return dir != dir3;
            }
            return true;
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
            var value2: Float = (t == null ? 0.0 : Math.atan2((t.cy + t.yr) * 24.0 - t.hei * 0.5 - owner3.get_shootY(), (t.cx + t.xr) * 24.0 - owner3.get_shootX()));
            ang = value2;
        }
        var owner4: en.Hero = this.owner;
        var createFromHeroWeapon: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var value3: Null<Float> = 1.2;
        if (value3 == null) {
            value3 = 1.0;
        }
        var b: en.Bullet = new en.Bullet(owner4, createFromHeroWeapon, ang, value3, "smallArrow");
        b.init();
        b.enableHeroFalling(null);
        b.shootFromWeapon(this);
        b.maxDist = rcase * 24.0;
        b.tail = en.BulletTail.Line(cast(c, Int), 0.4, null);
        var bSpr: HSprite = b.spr;
        var old: SpriteLib = bSpr.lib;
        var oldName: String = bSpr.groupName;
        bSpr.set(null, "kunai");
        b.removeAllLights(true);
        var value4: Null<Float> = cast 2;
        if (value4 == null) {
            value4 = 1.0;
        }
        b.createLight(cast(c, Int), 1.2 * cast(value4, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
        b.onBulletHit = function(e: Entity, a: tool.atk.AttackData) {
        if (a.isSuccess()) {
            var dotDmg: Float = this.owner.getDoTValue(this.item, this.itemInf.props.dps, e, this);
            e.setAffectS(89, cast(this.itemInf.props.duration, Float), dotDmg, null);
        }
    };
        this.owner._level.fx.shoot(super.get_shootX(), this.get_shootY(), ang, b.getTailColor());
        FlashLight.create(this.owner._level, super.get_shootX(), this.get_shootY(), cast(c, Int), 48.0, 0.8, null, null);
        return false;
    }
}

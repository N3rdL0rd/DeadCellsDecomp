// This file has been completely decompiled.
package tool.weap.bow;

import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class LongBow extends tool.weap.BaseBow {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function shoot(bulletsOut: Array<en.Bullet>): Void {
        super.shoot(bulletsOut);
        var ang: Float = super.getBowTargetAng(cast Const.value0("ShootRange"), null, false);
        var owner: en.Hero = this.owner;
        var createFromHeroWeapon: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var b: en.Bullet = en.Bullet.shoot(owner, createFromHeroWeapon, ang, 1, "smallArrow");
        b.enableHeroFalling(null);
        b.shootFromWeapon(this);
        b.maxDist = (cast Const.value0("ShootRange")) * 24.0;
        b.tail = en.BulletTail.Line(cast(super.get_curSkillInf().glowColor, Int), 0.7, null);
        var bSpr: HSprite = b.spr;
                bSpr.set(null, "bumperArrow");
        var glowColor: Int = cast(super.get_curSkillInf().glowColor, Int);
        var value2: Null<Float> = cast 2;
        if (value2 == null) {
            value2 = 1.0;
        }
        b.removeAllLights(true);
        var rand: Float = 0.9 + Math.random() * 0.20000000000000007;
        b.createLight(glowColor, 1.2 * cast(value2, Float), 5.0 * rand, 0.35);
        b.beforeHit = (e2, a) -> a.setTag(2, b.getElapsedDistCase() >= cast(this.get_curSkillInf().props.range, Float));
        if (bulletsOut != null) {
            bulletsOut.push(b);
        }
        this.owner._level.fx.shoot(super.get_shootX(), super.get_shootY(), ang, b.getTailColor());
        FlashLight.create(this.owner._level, super.get_shootX(), super.get_shootY(), 33023, 48.0, 0.8, null, null);
    }
}

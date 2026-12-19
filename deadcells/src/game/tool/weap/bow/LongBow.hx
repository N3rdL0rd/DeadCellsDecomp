// This file has been completely decompiled.
package tool.weap.bow;

import libs.heaps.slib.AnimManager.SpriteLib;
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
        var ang: Float = super.getBowTargetAng(cast 11, null, false);
        var owner2: en.Hero = this.owner;
        var createFromHeroWeapon2: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var var58: Null<Float> = cast 1;
        if (var58 == null) {
            var58 = 1.0;
        }
        var b: en.Bullet = new en.Bullet(owner2, createFromHeroWeapon2, ang, var58, "smallArrow");
        b.init();
        b.enableHeroFalling(null);
        b.shootFromWeapon(this);
        b.maxDist = (cast 11) * 24.0;
        b.tail = en.BulletTail.Line(cast(super.get_curSkillInf().glowColor, Int), 0.7, null);
        var bSpr: HSprite = b.spr;
                bSpr.set(null, "bumperArrow");
        var glowColor2: Int = cast(super.get_curSkillInf().glowColor, Int);
        var var133: Null<Float> = cast 2;
        if (var133 == null) {
            var133 = 1.0;
        }
        b.removeAllLights(true);
        var var139: Float = 0.9 + Math.random() * 0.20000000000000007;
        b.createLight(glowColor2, 1.2 * cast(var133, Float), 5.0 * var139, 0.35);
        b.beforeHit = (this_, e) -> e.setTag(2, b.getElapsedDistCase() >= cast(this.get_curSkillInf().props.range, Float));
        if (bulletsOut != null) {
            bulletsOut.push(b);
        }
        this.owner._level.fx.shoot(super.get_shootX(), super.get_shootY(), ang, b.getTailColor());
        FlashLight.create(this.owner._level, super.get_shootX(), super.get_shootY(), 33023, 48.0, 0.8, null, null);
    }
}

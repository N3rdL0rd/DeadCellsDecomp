// This file has been completely decompiled.
package tool.weap;

import en.bu.BleedAxeBullet;

class BleedAxeWeapon extends tool.Weapon {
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
        var range: Float = (cast Const.value0("ShootRange")) * 0.66;
        var item: tool.InventItem = this.item;
        var inf: Rows.ItemRow2 = item.getItemData();
        var ang: Float = (this.owner.dir == 1 ? 0.0 : 3.14);
        var c: Null<Int> = super.get_curSkillInf().glowColor;
        var b: en.Bullet = new BleedAxeBullet(this.owner, tool.atk.AttackUtils.createFromHeroWeapon(this, null), ang, cast(inf.props.speed, Float), cast(super.get_curSkillInf().fxProps.fxInnerColor, Int), cast(super.get_curSkillInf().fxProps.fxOuterColor, Int));
        b.init();
        b.enableHeroFalling(0.5);
        b.shootFromWeapon(this);
        b.maxDist = range * 24.0;
        b.tail = en.BulletTail.Line(cast(c, Int), 0.4, null);
        var value: Null<Float> = cast 2;
        if (value == null) {
            value = 1.0;
        }
        b.removeAllLights(true);
        var rand: Float = 0.9 + Math.random() * 0.20000000000000007;
        b.createLight(cast(c, Int), 1.2 * cast(value, Float), 5.0 * rand, 0.35);
        b.beforeHit = (e, a) -> a.setTag(2, e.affects[89].length > 0 || e.affects[90].length > 0);
        b.onBulletHit = (e, a) -> {
            if (a.isSuccess()) {
                var fx2: Fx = this.owner._level.fx;
                var eCellX: Float = e.cx + e.xr;
                var scaleHeroValueToTier: Float = (b.cy + b.yr) * 24.0 - b.hei * 0.5;
                fx2.bloodHitFree(eCellX * 24.0, scaleHeroValueToTier, b.dir);
                e.bump(b.dir * cast(this.get_curSkillInf().props.bump, Float), 0.0, null);
                e.setAffectS(8, cast(this.get_curSkillInf().props.duration, Float) * e.getDiminishingFactor(23, 1, 5, null));
                var propsDuration: Float = cast(inf.props.duration, Float);
                scaleHeroValueToTier = Const.scaleHeroValueToTier(inf.props.dps, this.owner.getRelevantTierFor(this.item));
                scaleHeroValueToTier *= 1.0 + this.item.getDamageBonus();
                e.setAffectS(89, propsDuration, scaleHeroValueToTier, null);
            }
        };
        this.owner._level.fx.shoot(super.get_shootX(), this.get_shootY(), ang, b.getTailColor());
        FlashLight.create(this.owner._level, super.get_shootX(), this.get_shootY(), cast(c, Int), 48.0, 0.8, null, null);
        return false;
    }
}

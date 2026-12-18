// This file has been completely decompiled.
package tool.weap;

import en.bu.Torch;

class ThrowingTorch extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function get_shootY(): Float {
        var owner2: en.Hero = this.owner;
        return (owner2.cy + owner2.yr) * 24.0 - (this.owner.affects[0].length > 0 ? 24.0 : 33.599999999999994);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        super.consumeAmmo();
        var c: Null<Int> = super.get_curSkillInf().glowColor;
        this.owner._level.viewport.bumpDir(-this.owner.dir, 0.3);
        var b: Torch = new Torch(this.owner, tool.atk.AttackUtils.createFromHeroWeapon(this, null), this.item);
        b.init();
        b.shootFromWeapon(this);
        b.tail = en.BulletTail.Line(cast(c, Int), 0.4, null);
        var var40: Null<Float> = cast 2;
        if (var40 == null) {
            var40 = 1.0;
        }
        b.removeAllLights(true);
        var var45: Float = 0.9 + Math.random() * 0.20000000000000007;
        b.createLight(cast(c, Int), 1.2 * cast(var40, Float), 5.0 * var45, 0.35);
        b.onBulletHit = (this_, e) -> {
        if (e.isSuccess() && b.fireActive) {
            var dotDmg: Float = this.owner.getDoTValue(this.item, this.itemInf.props.dps, this_, this);
            this_.setAffectS(88, cast(this.itemInf.props.duration, Float), dotDmg, null);
        }
        return;
    };
        var sx: Float = super.get_shootX();
        var sy: Float = this.get_shootY();
        this.owner._level.fx.shoot(sx, sy, Math.atan2(b.dy + b.bdy, b.dx + b.bdx), b.getTailColor());
        FlashLight.create(this.owner._level, sx, sy, cast(c, Int), 48.0, 0.8, null, null);
        return false;
    }
}

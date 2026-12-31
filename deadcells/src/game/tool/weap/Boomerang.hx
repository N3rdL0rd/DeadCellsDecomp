// This file has been completely decompiled.
package tool.weap;

class Boomerang extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        var item: tool.InventItem = this.item;
        var maxAmmo: Int = this.item.getMaxAmmo();
        var flag: Bool;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            flag = false;
        } else {
            flag = item.getKindId() != null;
        }
        var hasAmmo: Bool;
        if (flag) {
            hasAmmo = item.getItemData().commonProps.ammo != null;
        } else {
            hasAmmo = false;
        }
        var maxAmmo3: Int;
        if (hasAmmo) {
            var maxAmmo2: Int = item.getMaxAmmo();
            var maxAmmo4: Int;
            if (maxAmmo < 0) {
                maxAmmo4 = 0;
            } else {
                if (maxAmmo2 < maxAmmo) {
                    maxAmmo4 = maxAmmo2;
                } else {
                    maxAmmo4 = maxAmmo;
                }
            }
            maxAmmo3 = maxAmmo4;
        } else {
            maxAmmo3 = maxAmmo;
        }
        @:bypassAccessor item.ammo = maxAmmo3;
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
        var c2: Int = 16711680;
        var ang: Float = (this.owner.dir == 1 ? 0.0 : 3.14) + Math.random() * 0.01 * (Std.random(2) * 2 - 1);
        var b: en.Boomerang = new en.Boomerang(this.owner, this.item, ang);
        b.init();
        b.onTouchTarget = (e) -> {
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(this.owner, this.item, this.get_curSkillInf().power);
        a.addTag(1);
        a.addTag(14);
        a.addTag(17);
        a.carrier = b;
        a.setTag(2, b.isPowerful && !this.item.hasTag("NoCritical"));
        tool.atk.AttackUtils.hit(a, e);
        if (a.isSuccess()) {
            return true;
        }
        if (!a.isSuccess() && !b.comingBack) {
            b.comeBack(true);
            b.dx = -b.dir;
            b.dy = 0.0;
        }
        return false;
    };
        b.onObstacle = () -> {
        if (!this.destroyed && !b.destroyed) {
            this.playHitSfx(null, null);
        }
        return;
    };
        this.owner._level.fx.shoot(super.get_shootX(), this.get_shootY(), ang, c2);
        FlashLight.create(this.owner._level, super.get_shootX(), this.get_shootY(), c2, 48.0, 0.8, null, null);
        return false;
    }
}

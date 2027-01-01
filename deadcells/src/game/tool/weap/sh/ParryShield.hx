// This file has been completely decompiled.
package tool.weap.sh;
class ParryShield extends tool.weap.BaseShield {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.holdAnimId = "blockParryShield";
        this.parryAnimId = "blockEndParryShield";
    }

    public override function counterBullet(a: tool.atk.AttackData, cBullet: en.Bullet, fullParry: Bool): en.Bullet {
        super.counterBullet(a, cBullet, fullParry);
        var dirAng: Int = (this.owner.dir == 1 ? -1 : 1);
        var value: Float = Const.rollRange([80.0]);
        var value8: Dynamic = value;
        var value9: Float = Const.toFloat(value8);
        var dmg: Float = value9 * cast(super.get_curSkillInf().props.pct, Float);
        a = tool.atk.AttackUtils.createFromHeroItem(this.owner, this.item, dmg);
        a.addTag(1);
        (new en.bu.CounteredBullet(this.owner, cBullet, a, (this.owner.dir == 1 ? 0.0 : 3.14) + Math.random() * 0.03 * (Std.random(2) * 2 - 1) + dirAng * 0.4, 1.0, 15167512)).init();
        a = tool.atk.AttackUtils.createFromHeroItem(this.owner, this.item, dmg);
        a.addTag(1);
        (new en.bu.CounteredBullet(this.owner, cBullet, a, (this.owner.dir == 1 ? 0.0 : 3.14) + Math.random() * 0.03 * (Std.random(2) * 2 - 1) + dirAng * 0.2, 1.0, 15167512)).init();
        a = tool.atk.AttackUtils.createFromHeroItem(this.owner, this.item, dmg);
        a.addTag(1);
        (new en.bu.CounteredBullet(this.owner, cBullet, a, (this.owner.dir == 1 ? 0.0 : 3.14) - dirAng * 0.03, 1.0, 15167512)).init();
        a = tool.atk.AttackUtils.createFromHeroItem(this.owner, this.item, dmg);
        a.addTag(1);
        var counteredBullet: en.bu.CounteredBullet = new en.bu.CounteredBullet(this.owner, cBullet, a, (this.owner.dir == 1 ? 0.0 : 3.14) + Math.random() * 0.03 * (Std.random(2) * 2 - 1) - dirAng * 0.1, 1.0, 15167512);
        counteredBullet.init();
        return counteredBullet;
    }

    public override function counterGrenade(source: en.Grenade): Void {
        super.counterGrenade(source);
        if (Std.is(source, en.gr.EnemyGrenadeHardy)) {
            return;
        }
        for (e in source.counter(this.item, this.owner.getRelevantTierFor(this.item), false)) {
            var eDx: Float = e.dx;
            var eDx2: Float = e.dx;
            e.dx = (eDx > 0.0 ? 1 : (eDx < 0.0 ? -1 : 0)) * ((eDx2 < 0.0 ? -eDx2 : eDx2) <= 0.3 ? 0.6 : 0.25);
            if (Std.is(e, en.Grenade)) {
                var grenade: en.Grenade = (cast e : en.Grenade);
                var rand: Float = (0.1 + Math.random() * 0.04999999999999999) * (Std.random(2) * 2 - 1);
                var cd2: tool.Cooldown = grenade.cd;
                var cd3: tool.Cooldown = grenade.cd;
                var frames: Float = grenade.cd.getF("gTimer");
                cd2.setF("gTimer", (frames / grenade.cd.baseFps + rand) * cd3.baseFps, false);
            }
        }
    }
}

// This file has been completely decompiled.
package tool.weap;

import en.bu.BleedAxeBullet;

class BleedAxeWeapon extends tool.Cooldown.Weapon {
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
        var range: Float = (cast 11) * 0.66;
        var item: tool.InventItem = this.item;
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind: tool.InventItemKind = item.kind;
            var enumParam: String;
            switch (kind) {
                case Weapon(enumParam108):
                    enumParam = enumParam108;
                case Active(enumParam109):
                    enumParam = enumParam109;
                case Talisman(enumParam110):
                    enumParam = enumParam110;
                case BagItem(enumParam111):
                    enumParam = enumParam111;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam112):
                    enumParam = enumParam112;
                case PreciousLoot(enumParam113):
                    enumParam = enumParam113;
                case Meta(enumParam114):
                    enumParam = enumParam114;
                case Perk(enumParam115):
                    enumParam = enumParam115;
                case Skin(enumParam116):
                    enumParam = enumParam116;
                case Head(enumParam117):
                    enumParam = enumParam117;
                case Aspect(enumParam118):
                    enumParam = enumParam118;
                case BossRushStatueUnlock(enumParam119):
                    enumParam = enumParam119;
            }
            item._itemData = dataItem.byId.get(enumParam);
        }
        var inf: Rows.ItemRow2 = item._itemData;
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
        var value2: Float = 0.9 + Math.random() * 0.20000000000000007;
        b.createLight(cast(c, Int), 1.2 * cast(value, Float), 5.0 * value2, 0.35);
        b.beforeHit = (e, a) -> a.setTag(2, e.affects[89].length > 0 || e.affects[90].length > 0);
        b.onBulletHit = (e, a) -> {
            if (a.isSuccess()) {
                var fx2: Fx = this.owner._level.fx;
                var value3: Float = e.cx + e.xr;
                var scaleHeroValueToTier: Float = (b.cy + b.yr) * 24.0 - b.hei * 0.5;
                fx2.bloodHitFree(value3 * 24.0, scaleHeroValueToTier, b.dir);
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

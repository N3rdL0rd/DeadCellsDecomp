// This file has been completely decompiled.
package tool.weap;

import en.bu.BleedAxeBullet;

enum __ClosureCtx_22738 {
    Ctx(arg0: Rows.ItemRow2, arg1: en.Bullet, arg2: tool.weap.BleedAxeWeapon);
}

class BleedAxeWeapon extends tool.Cooldown.Weapon {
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
        var range: Float = (cast 11) * 0.66;
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            var var12: String;
            switch (kind2) {
                case Weapon(enumParam108):
                    var12 = enumParam108;
                case Active(enumParam109):
                    var12 = enumParam109;
                case Talisman(enumParam110):
                    var12 = enumParam110;
                case BagItem(enumParam111):
                    var12 = enumParam111;
                case __D_Passive:
                    var12 = null;
                case Consumable(enumParam112):
                    var12 = enumParam112;
                case PreciousLoot(enumParam113):
                    var12 = enumParam113;
                case Meta(enumParam114):
                    var12 = enumParam114;
                case Perk(enumParam115):
                    var12 = enumParam115;
                case Skin(enumParam116):
                    var12 = enumParam116;
                case Head(enumParam117):
                    var12 = enumParam117;
                case Aspect(enumParam118):
                    var12 = enumParam118;
                case BossRushStatueUnlock(enumParam119):
                    var12 = enumParam119;
            }
            item3._itemData = dataItem.byId.get(var12);
        }
        var inf: Rows.ItemRow2 = item3._itemData;
        var ang: Float = (this.owner.dir == 1 ? 0.0 : 3.14);
        var c: Null<Int> = super.get_curSkillInf().glowColor;
        var b: en.Bullet = new BleedAxeBullet(this.owner, tool.atk.AttackUtils.createFromHeroWeapon(this, null), ang, cast(inf.props.speed, Float), cast(super.get_curSkillInf().fxProps.fxInnerColor, Int), cast(super.get_curSkillInf().fxProps.fxOuterColor, Int));
        b.init();
        b.enableHeroFalling(0.5);
        b.shootFromWeapon(this);
        b.maxDist = range * 24.0;
        b.tail = en.BulletTail.Line(cast(c, Int), 0.4, null);
        var var74: Null<Float> = cast 2;
        if (var74 == null) {
            var74 = 1.0;
        }
        b.removeAllLights(true);
        var var80: Float = 0.9 + Math.random() * 0.20000000000000007;
        b.createLight(cast(c, Int), 1.2 * cast(var74, Float), 5.0 * var80, 0.35);
        b.beforeHit = (e, a) -> a.setTag(2, e.affects[89].length > 0 || e.affects[90].length > 0);
        b.onBulletHit = (e, a) -> {
            if (a.isSuccess()) {
                var fx2: Fx = this.owner._level.fx;
                var var27: Float = e.cx + e.xr;
                var var11: Float = (b.cy + b.yr) * 24.0 - b.hei * 0.5;
                fx2.bloodHitFree(var27 * 24.0, var11, b.dir);
                e.bump(b.dir * cast(this.get_curSkillInf().props.bump, Float), 0.0, null);
                e.setAffectS(8, cast(this.get_curSkillInf().props.duration, Float) * e.getDiminishingFactor(23, 1, 5, null));
                var propsDuration: Float = cast(inf.props.duration, Float);
                var11 = Const.scaleHeroValueToTier(inf.props.dps, this.owner.getRelevantTierFor(this.item));
                var11 *= 1.0 + this.item.getDamageBonus();
                e.setAffectS(89, propsDuration, var11, null);
            }
        };
        this.owner._level.fx.shoot(super.get_shootX(), this.get_shootY(), ang, b.getTailColor());
        FlashLight.create(this.owner._level, super.get_shootX(), this.get_shootY(), cast(c, Int), 48.0, 0.8, null, null);
        return false;
    }

    public static function __anon_36166(inf: __ClosureCtx_22738, b: Entity, this_: tool.atk.AttackData): Void {
        if (this_.isSuccess()) {
            var fx2: Fx = (switch (inf) { case __ClosureCtx_22738.Ctx(_, _, __param): __param; }).owner._level.fx;
            var var27: Float = b.cx + b.xr;
            var var11: Float = (switch (inf) { case __ClosureCtx_22738.Ctx(_, __param, _): __param; }).cy;
            var11 += (switch (inf) { case __ClosureCtx_22738.Ctx(_, __param, _): __param; }).yr;
            var11 *= 24.0;
            var11 -= (switch (inf) { case __ClosureCtx_22738.Ctx(_, __param, _): __param; }).hei * 0.5;
            fx2.bloodHitFree(var27 * 24.0, var11, (switch (inf) { case __ClosureCtx_22738.Ctx(_, __param, _): __param; }).dir);
            b.bump((switch (inf) { case __ClosureCtx_22738.Ctx(_, __param, _): __param; }).dir * cast((switch (inf) { case __ClosureCtx_22738.Ctx(_, _, __param): __param; }).get_curSkillInf().props.bump, Float), 0.0, null);
            b.setAffectS(8, cast((switch (inf) { case __ClosureCtx_22738.Ctx(_, _, __param): __param; }).get_curSkillInf().props.duration, Float) * b.getDiminishingFactor(23, 1, 5, null));
            var propsDuration: Float = cast((switch (inf) { case __ClosureCtx_22738.Ctx(__param, _, _): __param; }).props.duration, Float);
            var11 = Const.scaleHeroValueToTier((switch (inf) { case __ClosureCtx_22738.Ctx(__param, _, _): __param; }).props.dps, (switch (inf) { case __ClosureCtx_22738.Ctx(_, _, __param): __param; }).owner.getRelevantTierFor((switch (inf) { case __ClosureCtx_22738.Ctx(_, _, __param): __param; }).item));
            var11 *= 1.0 + (switch (inf) { case __ClosureCtx_22738.Ctx(_, _, __param): __param; }).item.getDamageBonus();
            b.setAffectS(89, propsDuration, var11, null);
        }
    }
}

// This file has been completely decompiled.
package tool.weap;

import level.LevelAudio;

class GodAxeWeapon extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function get_shootY(): Float {
        var owner2: en.Hero = this.owner;
        return (owner2.cy + owner2.yr) * 24.0 - (this.owner.affects[0].length > 0 ? 24.0 : 33.599999999999994);
    }

    public override function onOutOfAmmoTry(): Void {
        var owner2: en.Hero = this.owner;
        if (owner2.life <= 0 || owner2.destroyed) {
            return;
        }
        var recalled: Bool = false;
        var var10: Array<en.loot.Ammo> = pr.Level.inlineL41(this.owner._level.entitiesByClass, 60619);
        for (e in var10) {
            if (e.life > 0 && !e.destroyed && e.item == this.item && !e.magneting && e._team == pr.Game.ME.hero._team) {
                e.fallFromEntity(null);
                e.cancelVelocities();
                e.startMagnet(this.owner);
                e.unlock();
                var lAudio2: LevelAudio;
                lAudio2 = this.owner._level.lAudio;
                var loadCache2: hxd.res.Sound;
                loadCache2 = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/pick_spear.wav", hxd.res.Sound); }) : hxd.res.Sound);
                var owner4: en.Hero;
                owner4 = this.owner;
                var owner3: en.Hero;
                owner3 = this.owner;
                lAudio2.playEventAt(loadCache2, (owner4.cx + owner4.xr) * 24.0, (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5, null, null, null);
                if (!recalled) {
                    var propsDuration: Float;
                    propsDuration = cast(super.get_curSkillInf().props.duration, Float);
                    if (propsDuration > 0.0) {
                        this.owner.lookAt(e);
                        this.owner.lockControlsS(cast(super.get_curSkillInf().props.duration, Float));
                        this.owner.spr.get_anim().play("atkPunchA", null, null).reverse();
                    }
                    this.owner._level.fx.axeRecalled((e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, this.owner.get_shootX(), this.owner.get_shootY(), 4678079);
                    super.get_curSkill().startCooldown(this.itemInf.props.castTime);
                }
                recalled = true;
            }
        }
    }

    public function recallDamage(snapped: Entity): Void {
        if (snapped.life <= 0 || snapped.destroyed) {
            return;
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        a.overrideBaseDamage(this.itemInf.props.power);
        var owner2: en.Hero = this.owner;
        var var20: Int = (owner2 == null ? snapped.dir : ((owner2.cx + owner2.xr) * 24.0 < (snapped.cx + snapped.xr) * 24.0 ? -1 : 1));
        snapped.bump(var20 * cast(this.itemInf.props.bump, Float), 0.0, null);
        var var44: Float = cast(this.itemInf.props.lock, Float) * snapped.getDiminishingFactor(40, 2, 8, null);
        snapped.setAffectS(8, var44);
        a.addTag(7);
        tool.atk.AttackUtils.hit(a, snapped);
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
                case Weapon(enumParam107):
                    var12 = enumParam107;
                case Active(enumParam108):
                    var12 = enumParam108;
                case Talisman(enumParam109):
                    var12 = enumParam109;
                case BagItem(enumParam110):
                    var12 = enumParam110;
                case __D_Passive:
                    var12 = null;
                case Consumable(enumParam111):
                    var12 = enumParam111;
                case PreciousLoot(enumParam112):
                    var12 = enumParam112;
                case Meta(enumParam113):
                    var12 = enumParam113;
                case Perk(enumParam114):
                    var12 = enumParam114;
                case Skin(enumParam115):
                    var12 = enumParam115;
                case Head(enumParam116):
                    var12 = enumParam116;
                case Aspect(enumParam117):
                    var12 = enumParam117;
                case BossRushStatueUnlock(enumParam118):
                    var12 = enumParam118;
            }
            item3._itemData = dataItem.byId.get(var12);
        }
        var inf: Rows.ItemRow2 = item3._itemData;
        var ang: Float = (this.owner.dir == 1 ? 0.0 : 3.14);
        var c: Null<Int> = super.get_curSkillInf().glowColor;
        var b: en.Bullet = new en.bu.GodAxeBullet(this.owner, tool.atk.AttackUtils.createFromHeroWeapon(this, null), this, ang, cast(inf.props.speed, Float), cast(super.get_curSkillInf().fxProps.fxInnerColor, Int), cast(super.get_curSkillInf().fxProps.fxOuterColor, Int));
        b.init();
        b.enableHeroFalling(0.5);
        (cast b : en.Bullet).shootFromWeapon(this);
        b.maxDist = range * 24.0;
        b.tail = en.BulletTail.Line(cast(c, Int), 0.4, null);
        var var74: Null<Float> = cast 2;
        if (var74 == null) {
            var74 = 1.0;
        }
        b.removeAllLights(true);
        var var80: Float = 0.9 + Math.random() * 0.20000000000000007;
        b.createLight(cast(c, Int), 1.2 * cast(var74, Float), 5.0 * var80, 0.35);
        b.onBulletHit = (this_, e) -> {
        if (e.isSuccess()) {
            this_.bump(b.dir * cast(this.get_curSkillInf().props.bump, Float), 0.0, null);
        }
        return;
    };
        this.owner._level.fx.shoot(super.get_shootX(), this.get_shootY(), ang, (cast b : en.Bullet).getTailColor());
        FlashLight.create(this.owner._level, super.get_shootX(), this.get_shootY(), cast(c, Int), 48.0, 0.8, null, null);
        return false;
    }
}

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
                loadCache2 = (cast hxd.Res.get_loader().loadCache("sfx/inter/pick_spear.wav", hxd.res.Sound) : hxd.res.Sound);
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
        var var20: Int;
        if (owner2 == null) {
            var20 = snapped.dir;
        } else {
            var20 = ((owner2.cx + owner2.xr) * 24.0 < (snapped.cx + snapped.xr) * 24.0 ? -1 : 1);
        }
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
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = item3._itemData;
        var ang: Float = (this.owner.dir == 1 ? 0.0 : 3.14);
        var c: Null<Int> = super.get_curSkillInf().glowColor;
        var b: en.bu.GodAxeBullet = new en.bu.GodAxeBullet(this.owner, tool.atk.AttackUtils.createFromHeroWeapon(this, null), this, ang, cast(inf.props.speed, Float), cast(super.get_curSkillInf().fxProps.fxInnerColor, Int), cast(super.get_curSkillInf().fxProps.fxOuterColor, Int));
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

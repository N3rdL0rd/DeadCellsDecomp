// This file has been completely decompiled.
package tool.weap;

class Boomerang extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        var item2: tool.InventItem = this.item;
        var maxAmmo: Int = this.item.getMaxAmmo();
        var var17: Bool;
        var var15: String;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            var17 = false;
        } else {
            var kind2: tool.InventItemKind = item2.kind;
            switch (kind2) {
                case Weapon(enumParam67):
                    var15 = enumParam67;
                case Active(enumParam68):
                    var15 = enumParam68;
                case Talisman(enumParam69):
                    var15 = enumParam69;
                case BagItem(enumParam70):
                    var15 = enumParam70;
                case __D_Passive:
                    var15 = null;
                case Consumable(enumParam71):
                    var15 = enumParam71;
                case PreciousLoot(enumParam72):
                    var15 = enumParam72;
                case Meta(enumParam73):
                    var15 = enumParam73;
                case Perk(enumParam74):
                    var15 = enumParam74;
                case Skin(enumParam75):
                    var15 = enumParam75;
                case Head(enumParam76):
                    var15 = enumParam76;
                case Aspect(enumParam77):
                    var15 = enumParam77;
                case BossRushStatueUnlock(enumParam78):
                    var15 = enumParam78;
            }
            var17 = var15 != null;
        }
        var var23: Bool;
        if (var17) {
            if (item2._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = item2.kind;
                switch (kind3) {
                    case Weapon(enumParam79):
                        var15 = enumParam79;
                    case Active(enumParam80):
                        var15 = enumParam80;
                    case Talisman(enumParam81):
                        var15 = enumParam81;
                    case BagItem(enumParam82):
                        var15 = enumParam82;
                    case __D_Passive:
                        var15 = null;
                    case Consumable(enumParam83):
                        var15 = enumParam83;
                    case PreciousLoot(enumParam84):
                        var15 = enumParam84;
                    case Meta(enumParam85):
                        var15 = enumParam85;
                    case Perk(enumParam86):
                        var15 = enumParam86;
                    case Skin(enumParam87):
                        var15 = enumParam87;
                    case Head(enumParam88):
                        var15 = enumParam88;
                    case Aspect(enumParam89):
                        var15 = enumParam89;
                    case BossRushStatueUnlock(enumParam90):
                        var15 = enumParam90;
                }
                item2._itemData = dataItem.byId.get(var15);
            }
            var23 = item2._itemData.commonProps.ammo != null;
        } else {
            var23 = false;
        }
        var var27: Int;
        if (var23) {
            var maxAmmo2: Int = item2.getMaxAmmo();
            var var28: Int;
            if (maxAmmo < 0) {
                var28 = 0;
            } else {
                if (maxAmmo2 < maxAmmo) {
                    var28 = maxAmmo2;
                } else {
                    var28 = maxAmmo;
                }
            }
            var27 = var28;
        } else {
            var27 = maxAmmo;
        }
        item2.ammo = var27;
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
        var c1: Int = 16711680;
        var ang: Float = (this.owner.dir == 1 ? 0.0 : 3.14) + Math.random() * 0.01 * (Std.random(2) * 2 - 1);
        var b: en.Boomerang = new en.Boomerang(this.owner, this.item, ang);
        b.init();
        b.onTouchTarget = (this_) -> {
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(this.owner, this.item, this.get_curSkillInf().power);
        a.addTag(1);
        a.addTag(14);
        a.addTag(17);
        a.carrier = b;
        a.setTag(2, b.isPowerful && !this.item.hasTag("NoCritical"));
        tool.atk.AttackUtils.hit(a, this_);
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
            this.playHitSfx(null, null, false, null, null);
        }
        return;
    };
        this.owner._level.fx.shoot(super.get_shootX(), this.get_shootY(), ang, c1);
        FlashLight.create(this.owner._level, super.get_shootX(), this.get_shootY(), c1, 48.0, 0.8, null, null);
        return false;
    }
}

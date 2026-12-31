// This file has been completely decompiled.
package tool.weap;

class Boomerang extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        var item: tool.InventItem = this.item;
        var maxAmmo: Int = this.item.getMaxAmmo();
        var flag: Bool;
        var enumParam: String;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            flag = false;
        } else {
            var kind2: tool.InventItemKind = item.kind;
            switch (kind2) {
                case Weapon(enumParam67):
                    enumParam = enumParam67;
                case Active(enumParam68):
                    enumParam = enumParam68;
                case Talisman(enumParam69):
                    enumParam = enumParam69;
                case BagItem(enumParam70):
                    enumParam = enumParam70;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam71):
                    enumParam = enumParam71;
                case PreciousLoot(enumParam72):
                    enumParam = enumParam72;
                case Meta(enumParam73):
                    enumParam = enumParam73;
                case Perk(enumParam74):
                    enumParam = enumParam74;
                case Skin(enumParam75):
                    enumParam = enumParam75;
                case Head(enumParam76):
                    enumParam = enumParam76;
                case Aspect(enumParam77):
                    enumParam = enumParam77;
                case BossRushStatueUnlock(enumParam78):
                    enumParam = enumParam78;
            }
            flag = enumParam != null;
        }
        var flag2: Bool;
        if (flag) {
            if (item._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = item.kind;
                switch (kind3) {
                    case Weapon(enumParam79):
                        enumParam = enumParam79;
                    case Active(enumParam80):
                        enumParam = enumParam80;
                    case Talisman(enumParam81):
                        enumParam = enumParam81;
                    case BagItem(enumParam82):
                        enumParam = enumParam82;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam83):
                        enumParam = enumParam83;
                    case PreciousLoot(enumParam84):
                        enumParam = enumParam84;
                    case Meta(enumParam85):
                        enumParam = enumParam85;
                    case Perk(enumParam86):
                        enumParam = enumParam86;
                    case Skin(enumParam87):
                        enumParam = enumParam87;
                    case Head(enumParam88):
                        enumParam = enumParam88;
                    case Aspect(enumParam89):
                        enumParam = enumParam89;
                    case BossRushStatueUnlock(enumParam90):
                        enumParam = enumParam90;
                }
                item._itemData = dataItem.byId.get(enumParam);
            }
            flag2 = item._itemData.commonProps.ammo != null;
        } else {
            flag2 = false;
        }
        var maxAmmo3: Int;
        if (flag2) {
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
            this.playHitSfx(null, null);
        }
        return;
    };
        this.owner._level.fx.shoot(super.get_shootX(), this.get_shootY(), ang, c1);
        FlashLight.create(this.owner._level, super.get_shootX(), this.get_shootY(), c1, 48.0, 0.8, null, null);
        return false;
    }
}

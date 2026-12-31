// This file has been completely decompiled.
package tool.weap;

class ThrowableStuff extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.owner.heroSignals.attackDealtSignal.add(this.onOwnerAttackResultDealt, null, null, null);
    }

    public function onOwnerAttackResultDealt(atk: tool.atk.AttackData, target: Entity): Void {
        if (target.life <= 0 && atk.source != null && Std.is(atk.source, en.Hero) && Std.is(target, en.Mob)) {
            if (!(cast target : en.Mob).isTrashMob()) {
                this.gainAmmo();
            }
            if (this.item.hasAffix("DeepPockets") && (atk.sourceItem == this.item || atk.sourceWeapon == this)) {
                var i: Int;
                i = 0;
                var item: tool.InventItem;
                item = this.item;
                if (item._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var kind: tool.InventItemKind;
                    kind = item.kind;
                    var enumParam: String;
                    switch (kind) {
                        case Weapon(enumParam51):
                            enumParam = enumParam51;
                        case Active(enumParam52):
                            enumParam = enumParam52;
                        case Talisman(enumParam53):
                            enumParam = enumParam53;
                        case BagItem(enumParam54):
                            enumParam = enumParam54;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam55):
                            enumParam = enumParam55;
                        case PreciousLoot(enumParam56):
                            enumParam = enumParam56;
                        case Meta(enumParam57):
                            enumParam = enumParam57;
                        case Perk(enumParam58):
                            enumParam = enumParam58;
                        case Skin(enumParam59):
                            enumParam = enumParam59;
                        case Head(enumParam60):
                            enumParam = enumParam60;
                        case Aspect(enumParam61):
                            enumParam = enumParam61;
                        case BossRushStatueUnlock(enumParam62):
                            enumParam = enumParam62;
                    }
                    item._itemData = dataItem.byId.get(enumParam);
                }
                var n: Int;
                n = (cast(item._itemData.commonProps.ammo, Int) : Int) - 1;
                while (i < n) {
                    i++;
                    this.gainAmmo();
                }
            }
        }
    }

    public function gainAmmo(): Void {
        if ((pr.Game.ME == null || pr.Game.ME.data.cgData == null || !pr.Game.ME.data.cgData.unlimitedAmmo) && this.item.ammo >= this.item.getMaxAmmo()) {
            return;
        }
        pr.Game.ME.hud.highlightItem(this.item);
        var item: tool.InventItem = this.item;
        var n: Int = item.ammo + 1;
        var flag: Bool;
        var enumParam: String;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            flag = false;
        } else {
            var kind2: tool.InventItemKind = item.kind;
            switch (kind2) {
                case Weapon(enumParam85):
                    enumParam = enumParam85;
                case Active(enumParam86):
                    enumParam = enumParam86;
                case Talisman(enumParam87):
                    enumParam = enumParam87;
                case BagItem(enumParam88):
                    enumParam = enumParam88;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam89):
                    enumParam = enumParam89;
                case PreciousLoot(enumParam90):
                    enumParam = enumParam90;
                case Meta(enumParam91):
                    enumParam = enumParam91;
                case Perk(enumParam92):
                    enumParam = enumParam92;
                case Skin(enumParam93):
                    enumParam = enumParam93;
                case Head(enumParam94):
                    enumParam = enumParam94;
                case Aspect(enumParam95):
                    enumParam = enumParam95;
                case BossRushStatueUnlock(enumParam96):
                    enumParam = enumParam96;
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
                    case Weapon(enumParam97):
                        enumParam = enumParam97;
                    case Active(enumParam98):
                        enumParam = enumParam98;
                    case Talisman(enumParam99):
                        enumParam = enumParam99;
                    case BagItem(enumParam100):
                        enumParam = enumParam100;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam101):
                        enumParam = enumParam101;
                    case PreciousLoot(enumParam102):
                        enumParam = enumParam102;
                    case Meta(enumParam103):
                        enumParam = enumParam103;
                    case Perk(enumParam104):
                        enumParam = enumParam104;
                    case Skin(enumParam105):
                        enumParam = enumParam105;
                    case Head(enumParam106):
                        enumParam = enumParam106;
                    case Aspect(enumParam107):
                        enumParam = enumParam107;
                    case BossRushStatueUnlock(enumParam108):
                        enumParam = enumParam108;
                }
                item._itemData = dataItem.byId.get(enumParam);
            }
            flag2 = item._itemData.commonProps.ammo != null;
        } else {
            flag2 = false;
        }
        var ammo: Int;
        if (flag2) {
            var maxAmmo: Int = item.getMaxAmmo();
            var maxAmmo2: Int;
            if (n < 0) {
                maxAmmo2 = 0;
            } else {
                if (maxAmmo < n) {
                    maxAmmo2 = maxAmmo;
                } else {
                    maxAmmo2 = n;
                }
            }
            ammo = maxAmmo2;
        } else {
            ammo = n;
        }
        @:bypassAccessor item.ammo = ammo;
        super.updateAmmoHud();
    }

    public override function onExecute(): Bool {
        super.onExecute();
        super.consumeAmmo();
        var c: Null<Int> = super.get_curSkillInf().glowColor;
        var rcase: Float = cast 11;
        var owner2: en.Hero = this.owner;
        var th: tool.TargetHelper = owner2._team.get_targetHelper().init(owner2);
        th.removeIf(function(e: Entity): Bool {
            if (Std.is(e, en.inter.Door) || Std.is(e, en.inter.HiddenBlock)) {
                return true;
            }
            var arg0Owner: en.Hero = this.owner;
            var dir: Int = arg0Owner.dir;
            var owner2: Int = e == null ? arg0Owner.dir : ((e.cx + e.xr) * 24.0 < (arg0Owner.cx + arg0Owner.xr) * 24.0 ? -1 : 1);
            return dir != owner2;
        });
        th.filterByDistance(rcase * 2.0, null, null);
        th.filterUntargetables();
        th.removeBreakables();
        th.filterBySight(null, (null : Null<Int>));
        th.closestTo(th.owner, rcase * 2.0, 1.6);
        th.importantMob(2.0);
        th.is(en.Mob, cast 10);
        var t: Entity = th.getBest();
        var ang: Float;
        if (t == null) {
            ang = this.owner.dir == 1 ? 0.0 : Math.PI;
        } else {
            var owner3: Entity = this.owner;
            ang = t == null ? 0.0 : Math.atan2((t.cy + t.yr) * 24.0 - t.hei * 0.5 - owner3.get_shootY(), (t.cx + t.xr) * 24.0 - owner3.get_shootX());
        }
        var b: en.bu.Stuff = new en.bu.Stuff(this.owner, tool.atk.AttackUtils.createFromHeroWeapon(this, null), ang, cast(super.get_curSkillInf().props.speed, Float), cast(c, Int), cast(super.get_curSkillInf().props.duration, Float));
        b.init();
        b.shootFromWeapon(this);
        this.owner._level.fx.shoot(super.get_shootX(), super.get_shootY(), ang, b.getTailColor());
        FlashLight.create(this.owner._level, super.get_shootX(), super.get_shootY(), cast(c, Int), 48.0, 0.8, null, null);
        return false;
    }

    public override function dispose(): Void {
        super.dispose();
        this.owner.heroSignals.attackDealtSignal.remove(this.onOwnerAttackResultDealt);
    }
}

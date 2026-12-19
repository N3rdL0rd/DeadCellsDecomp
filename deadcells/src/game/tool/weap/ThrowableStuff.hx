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
                var item2: tool.InventItem;
                item2 = this.item;
                if (item2._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var kind2: tool.InventItemKind;
                    kind2 = item2.kind;
                    var var19: String;
                    switch (kind2) {
                        case Weapon(enumParam51):
                            var19 = enumParam51;
                        case Active(enumParam52):
                            var19 = enumParam52;
                        case Talisman(enumParam53):
                            var19 = enumParam53;
                        case BagItem(enumParam54):
                            var19 = enumParam54;
                        case __D_Passive:
                            var19 = null;
                        case Consumable(enumParam55):
                            var19 = enumParam55;
                        case PreciousLoot(enumParam56):
                            var19 = enumParam56;
                        case Meta(enumParam57):
                            var19 = enumParam57;
                        case Perk(enumParam58):
                            var19 = enumParam58;
                        case Skin(enumParam59):
                            var19 = enumParam59;
                        case Head(enumParam60):
                            var19 = enumParam60;
                        case Aspect(enumParam61):
                            var19 = enumParam61;
                        case BossRushStatueUnlock(enumParam62):
                            var19 = enumParam62;
                    }
                    item2._itemData = dataItem.byId.get(var19);
                }
                var var48: Int;
                var48 = (cast(item2._itemData.commonProps.ammo, Int) : Int) - 1;
                while (i < var48) {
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
        var item2: tool.InventItem = this.item;
        var var41: Int = item2.ammo + 1;
        var var16: Bool;
        var var14: String;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            var16 = false;
        } else {
            var kind2: tool.InventItemKind = item2.kind;
            switch (kind2) {
                case Weapon(enumParam85):
                    var14 = enumParam85;
                case Active(enumParam86):
                    var14 = enumParam86;
                case Talisman(enumParam87):
                    var14 = enumParam87;
                case BagItem(enumParam88):
                    var14 = enumParam88;
                case __D_Passive:
                    var14 = null;
                case Consumable(enumParam89):
                    var14 = enumParam89;
                case PreciousLoot(enumParam90):
                    var14 = enumParam90;
                case Meta(enumParam91):
                    var14 = enumParam91;
                case Perk(enumParam92):
                    var14 = enumParam92;
                case Skin(enumParam93):
                    var14 = enumParam93;
                case Head(enumParam94):
                    var14 = enumParam94;
                case Aspect(enumParam95):
                    var14 = enumParam95;
                case BossRushStatueUnlock(enumParam96):
                    var14 = enumParam96;
            }
            var16 = var14 != null;
        }
        var var21: Bool;
        if (var16) {
            if (item2._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = item2.kind;
                switch (kind3) {
                    case Weapon(enumParam97):
                        var14 = enumParam97;
                    case Active(enumParam98):
                        var14 = enumParam98;
                    case Talisman(enumParam99):
                        var14 = enumParam99;
                    case BagItem(enumParam100):
                        var14 = enumParam100;
                    case __D_Passive:
                        var14 = null;
                    case Consumable(enumParam101):
                        var14 = enumParam101;
                    case PreciousLoot(enumParam102):
                        var14 = enumParam102;
                    case Meta(enumParam103):
                        var14 = enumParam103;
                    case Perk(enumParam104):
                        var14 = enumParam104;
                    case Skin(enumParam105):
                        var14 = enumParam105;
                    case Head(enumParam106):
                        var14 = enumParam106;
                    case Aspect(enumParam107):
                        var14 = enumParam107;
                    case BossRushStatueUnlock(enumParam108):
                        var14 = enumParam108;
                }
                item2._itemData = dataItem.byId.get(var14);
            }
            var21 = item2._itemData.commonProps.ammo != null;
        } else {
            var21 = false;
        }
        var var25: Int;
        if (var21) {
            var maxAmmo: Int = item2.getMaxAmmo();
            var var26: Int;
            if (var41 < 0) {
                var26 = 0;
            } else {
                if (maxAmmo < var41) {
                    var26 = maxAmmo;
                } else {
                    var26 = var41;
                }
            }
            var25 = var26;
        } else {
            var25 = var41;
        }
        item2.ammo = var25;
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
        var dir2: Int;
        var owner2: Int;
        if (!Std.is(e, en.inter.Door) && !Std.is(e, en.inter.HiddenBlock)) {
            var arg0Owner: en.Hero = this.owner;
            dir2 = arg0Owner.dir;
            if (e == null) {
                owner2 = arg0Owner.dir;
            } else {
                owner2 = ((e.cx + e.xr) * 24.0 < (arg0Owner.cx + arg0Owner.xr) * 24.0 ? -1 : 1);
            }
        } else {
            return true;
        }
        return dir2 != owner2;
    });
        th.filterByDistance(rcase * 2.0, null, null);
        th.filterUntargetables();
        th.removeBreakables();
        th.filterBySight(null, null, null);
        var var37: Null<Float> = 1.6;
        if (var37 == null) {
            var37 = 1.0;
        }
        th.closestTo(th.owner, rcase * 2.0, var37);
        th.importantMob(2.0);
        th.is(en.Mob, cast 10);
        var t: Entity = th.getBest();
        var var47: Float;
        var ang: Float;
        if (t == null) {
            if (this.owner.dir == 1) {
                var47 = 0.0;
            } else {
                var47 = Math.PI;
            }
            ang = var47;
        } else {
            var owner3: Entity = this.owner;
            if (t == null) {
                var47 = 0.0;
            } else {
                var47 = Math.atan2((t.cy + t.yr) * 24.0 - t.hei * 0.5 - owner3.get_shootY(), (t.cx + t.xr) * 24.0 - owner3.get_shootX());
            }
            ang = var47;
        }
        var b: en.bu.Stuff = new en.bu.Stuff(this.owner, tool.atk.AttackUtils.createFromHeroWeapon(this, null), var47, cast(super.get_curSkillInf().props.speed, Float), cast(c, Int), cast(super.get_curSkillInf().props.duration, Float));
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

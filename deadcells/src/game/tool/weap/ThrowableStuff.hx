// This file has been completely decompiled.
package tool.weap;

class ThrowableStuff extends tool.Weapon {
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
                item.getItemData();
                var prevAmmo: Int;
                prevAmmo = (cast(item._itemData.commonProps.ammo, Int) : Int) - 1;
                while (i < prevAmmo) {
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
        var nextAmmo: Int = item.ammo + 1;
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
        var ammo: Int;
        if (hasAmmo) {
            var maxAmmo: Int = item.getMaxAmmo();
            var maxAmmo2: Int;
            if (nextAmmo < 0) {
                maxAmmo2 = 0;
            } else {
                if (maxAmmo < nextAmmo) {
                    maxAmmo2 = maxAmmo;
                } else {
                    maxAmmo2 = nextAmmo;
                }
            }
            ammo = maxAmmo2;
        } else {
            ammo = nextAmmo;
        }
        @:bypassAccessor item.ammo = ammo;
        super.updateAmmoHud();
    }

    public override function onExecute(): Bool {
        super.onExecute();
        super.consumeAmmo();
        var c: Null<Int> = super.get_curSkillInf().glowColor;
        var rcase: Float = cast Const.value0("ShootRange");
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

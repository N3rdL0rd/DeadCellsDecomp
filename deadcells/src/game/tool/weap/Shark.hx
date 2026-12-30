// This file has been completely decompiled.
package tool.weap;

class Shark extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        Assets.lib.get("atlas/Shark_Weapon_Thrown.atlas");
        Assets.lib.get("atlas/Shark_Weapon_Gnaw.atlas");
    }

    public override function get_shootX(): Float {
        var owner2: en.Hero = this.owner;
        return (owner2.cx + owner2.xr) * 24.0 + this.owner.dir * 10;
    }

    public override function get_shootY(): Float {
        var owner2: en.Hero = this.owner;
        return (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5;
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
        if (super.get_cycle() == 1) {
            this.owner._level.viewport.shakeS(0.5, 0.8, 0.4);
            this.owner.breakBreakableGround(this.owner.cx + Std.int(this.owner.dir * 3), this.owner.cy);
            if (super.checkGroundHit(3)) {
                var owner2: en.Hero;
                owner2 = this.owner;
                var owner3: en.Hero;
                owner3 = this.owner;
                this.owner._level.fx.groundStones((owner2.cx + owner2.xr) * 24.0 + this.owner.dir * 24 * 3, (owner3.cy + owner3.yr) * 24.0, null, null);
            }
        } else {
            if (super.get_cycle() >= 2) {
                this.owner.spr.get_anim().playCustomSequence("AtkSharkC_NOSHARK", 16, 32, null);
                this.throwShark();
                return true;
            }
        }
        var anyHit: Bool = false;
        var owner4: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner4._team == null) {
            e = null;
        } else {
            var var78: tool.Team = owner4._team;
            e = var78.opponentsIterator.reset(var78);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1, this._cycle);
                anyHit = true;
            }
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, e.affects[15].length > 0);
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess()) {
            var ownerDir: Int = this.owner.dir;
            var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
            e.bump(ownerDir * propsBump, -0.2, null);
        }
    }

    public function getTargetAng(rcase: Float, maxAngDist: Null<Float> = 0.3, prioritizeFlyings: Null<Bool> = true): Float {
        var owner2: en.Hero = this.owner;
        var th: tool.TargetHelper = owner2._team.get_targetHelper().init(owner2);
        th.filterOnlyInFront();
        th.removeIf(__anon_36255);
        th.filterAng((this.owner.dir == 1 ? 0.0 : 3.14), cast(maxAngDist, Float), cast(maxAngDist, Float) * 1.5, null);
        th.filterByDistance(rcase * 2.0, cast 0, null);
        th.scoreDistance(rcase, cast 1);
        th.filterUntargetables();
        th.removeBreakables();
        th.filterBySight(null, (null : Null<Int>));
        if (cast(prioritizeFlyings, Bool)) {
            th.flyingMob(1.4);
        }
        th.is(en.Mob, cast 10);
        var var52: Null<Float> = cast 2;
        if (var52 == null) {
            var52 = 1.0;
        }
        th.closestTo(th.owner, rcase, var52);
        th.importantMob(2.0);
        var e: Entity = th.getBest();
        if (e == null) {
            return (this.owner.dir == 1 ? 0.0 : -3.14) - 0.4 * this.owner.dir;
        }
        var owner4: en.Hero = this.owner;
        var var67: Int = (e == null ? owner4.dir : ((e.cx + e.xr) * 24.0 < (owner4.cx + owner4.xr) * 24.0 ? -1 : 1));
        var base: Float = (var67 == 1 ? 0.0 : 3.14);
        var owner3: en.Hero = this.owner;
        var var81: Float = (e == null ? 0.0 : Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - ((owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5), (e.cx + e.xr) * 24.0 - (owner3.cx + owner3.xr) * 24.0));
        var var115: Float = var81;
        while (var115 < -3.141592653589793) {
            var115 += 6.283185307179586;
        }
        while (var115 > 3.141592653589793) {
            var115 -= 6.283185307179586;
        }
        var var122: Float = base;
        while (var122 < -3.141592653589793) {
            var122 += 6.283185307179586;
        }
        while (var122 > 3.141592653589793) {
            var122 -= 6.283185307179586;
        }
        var d: Float = var115 - var122;
        while (d < -3.141592653589793) {
            d += 6.283185307179586;
        }
        while (d > 3.141592653589793) {
            d -= 6.283185307179586;
        }
        var var134: Float = -cast(maxAngDist, Float);
        var var31: Float = cast(maxAngDist, Float);
        var var33: Float;
        if (d < var134) {
            var33 = var134;
        } else {
            if (var31 < d) {
                var33 = var31;
            } else {
                var33 = d;
            }
        }
        return base + var33 - this.owner.dir * 0.2;
    }

    public function throwShark(): Void {
        var ang: Float = this.getTargetAng((cast 11) * 0.4, 0.2, null);
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            var var14: String;
            switch (kind2) {
                case Weapon(enumParam81):
                    var14 = enumParam81;
                case Active(enumParam82):
                    var14 = enumParam82;
                case Talisman(enumParam83):
                    var14 = enumParam83;
                case BagItem(enumParam84):
                    var14 = enumParam84;
                case __D_Passive:
                    var14 = null;
                case Consumable(enumParam85):
                    var14 = enumParam85;
                case PreciousLoot(enumParam86):
                    var14 = enumParam86;
                case Meta(enumParam87):
                    var14 = enumParam87;
                case Perk(enumParam88):
                    var14 = enumParam88;
                case Skin(enumParam89):
                    var14 = enumParam89;
                case Head(enumParam90):
                    var14 = enumParam90;
                case Aspect(enumParam91):
                    var14 = enumParam91;
                case BossRushStatueUnlock(enumParam92):
                    var14 = enumParam92;
            }
            item3._itemData = dataItem.byId.get(var14);
        }
        var inf: Rows.ItemRow2 = item3._itemData;
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var n: Int = 1;
        if (this.item.hasAffix("TripleBullets")) {
            n += 2;
        }
        var i: Int = 0;
        var offset: Float = (this.owner.dir == 1 ? -0.15 : 0.15);
        while (i < n) {
            if (!super.consumeAmmo()) {
                break;
            }
            var owner2: en.Hero = this.owner;
            var var25: Float = ang + i * offset;
            var b: en.bu.Shark = new en.bu.Shark(owner2, atk, var25, 1.1 + Math.random() * 0.09999999999999987);
            b.init();
            var curSkillInf: Rows.StrikeRow = super.get_curSkillInf();
            var glowColor2: Null<Int> = curSkillInf.glowColor;
            var glowColor3: Int = cast(curSkillInf.glowColor, Int);
            var var29: en.BulletTail = en.BulletTail.Line(glowColor3, 0.7, null);
            b.tail = var29;
            b.shootFromWeapon(this);
            var curSkillInf2: Rows.StrikeRow = super.get_curSkillInf();
            var glowColor4: Null<Int> = curSkillInf2.glowColor;
            var glowColor5: Int = cast(curSkillInf2.glowColor, Int);
            var var69: en.BulletTail = en.BulletTail.Line(glowColor5, 0.7, null);
            b.tail = var69;
            var c: Int = super.get_cycle();
            this.owner._level.fx.shoot(this.get_shootX(), this.get_shootY(), ang, 15297046);
            i++;
        }
    }

    public static function __anon_36255(e: Entity): Bool {
        if (!Std.is(e, en.inter.Door)) {
            return Std.is(e, en.inter.HiddenBlock);
        }
        return true;
    }
}

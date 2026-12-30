// This file has been completely decompiled.
package tool.weap;

import level.Platform;
import libs.heaps.slib.HSprite;

class SpikedBoots extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function dynOnFxFrame(s: tool.Weapon.WeaponSkill, cinf: Rows.StrikeRow): Void {
        super.dynOnFxFrame(s, cinf);
        var lastFx2: HSprite = this.lastFx;
        var lastFx3: HSprite = this.lastFx;
        lastFx3.posChanged = true;
        lastFx2.posChanged = true;
        var var17: Float = (cinf.props.scale != null && cinf.props.scale != (cast 0) ? cast(cinf.props.scale, Float) : 1.0);
        @:bypassAccessor lastFx3.scaleX = var17;
        @:bypassAccessor lastFx2.scaleY = var17;
    }

    public override function prepare(attackSpeed: Float): Void {
        super.prepare(attackSpeed);
        if (super.get_cycle() == 2) {
            this.owner.bump(0.0, cast(this.itemInf.props.bump, Float), null);
        }
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, cast 1);
        var owner2: en.Hero = this.owner;
        var var40: Float = cast(super.get_curSkillInf().props.bump, Float) * 1.5 * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var var44: Int = (var40 > 0.0 ? 1 : -1);
            var var52: Float = 0.5 + (owner2.dx + owner2.bdx + (var40 < 0.0 ? -var40 : var40)) * 5.0;
            var var54: Float;
            if (owner2.get_pf() == null) {
                var54 = 0.0;
            } else {
                var var58: Float;
                var58 = owner2.cx + owner2.xr;
                var var60: Int;
                if (var44 == -1) {
                    var60 = owner2.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner2.get_pf();
                    var60 = pf.left + pf.wid - 1 + 1;
                }
                var var67: Float;
                var67 = var58 - var60;
                var54 = (var67 < 0.0 ? -var67 : var67);
            }
            if (var52 < var54) {
                (cast owner2 : Entity).bump(var40, 0.0, true);
            }
        }
        if (super.get_cycle() == 1) {
            this.owner.bump(0.0, -cast(this.itemInf.props.bump, Float), null);
            this.owner.setAffectS(13, 0.75);
        }
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner3._team == null) {
            e = null;
        } else {
            var var84: tool.Team = owner3._team;
            e = var84.opponentsIterator.reset(var84);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1);
                anyHit = true;
            }
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, Std.is(e, en.Mob) && (cast e : en.Mob).hasSkillCharging());
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess() && atk.hasTag(2) && super.get_curSkillInf().props.duration != null) {
            e.setAffectS(8, cast(super.get_curSkillInf().props.duration, Float) * e.getDiminishingFactor(51, 1, 3, null));
        }
        e.bump(cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir * e.getDiminishingFactor(50, 5, 40, null), 0.0, null);
    }
}

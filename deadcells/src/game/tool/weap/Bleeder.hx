// This file has been completely decompiled.
package tool.weap;

import level.Platform;

class Bleeder extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
        var owner2: en.Hero = this.owner;
        var var35: Float = cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var var38: Int = (var35 > 0.0 ? 1 : -1);
            var var46: Float = 0.5 + (owner2.dx + owner2.bdx + (var35 < 0.0 ? -var35 : var35)) * 5.0;
            var var48: Float;
            if (owner2.get_pf() == null) {
                var48 = 0.0;
            } else {
                var var52: Float;
                var52 = owner2.cx + owner2.xr;
                var var54: Int;
                if (var38 == -1) {
                    var54 = owner2.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner2.get_pf();
                    var54 = pf.left + pf.wid - 1 + 1;
                }
                var var61: Float;
                var61 = var52 - var54;
                var48 = (var61 < 0.0 ? -var61 : var61);
            }
            if (var46 < var48) {
                (cast owner2 : Entity).bump(var35, 0.0, true);
            }
        }
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner3._team == null) {
            e = null;
        } else {
            var var66: tool.Team = owner3._team;
            e = var66.opponentsIterator.reset(var66);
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
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess()) {
            var dotDmg: Float = this.owner.getDoTValue(this.item, this.itemInf.props.dps, e, this);
            e.setAffectS(89, cast(this.itemInf.props.duration, Float), dotDmg, null);
        }
    }
}

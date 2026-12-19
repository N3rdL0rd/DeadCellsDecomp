// This file has been completely decompiled.
package tool.weap;

import level.Platform;

class Misericord extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.3);
        var owner2: en.Hero = this.owner;
        var var32: Float = 0.2 * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var var35: Int = (var32 > 0.0 ? 1 : -1);
            var var43: Float = 0.5 + (owner2.dx + owner2.bdx + (var32 < 0.0 ? -var32 : var32)) * 5.0;
            var var45: Float;
            if (owner2.get_pf() == null) {
                var45 = 0.0;
            } else {
                var var49: Float;
                var49 = owner2.cx + owner2.xr;
                var var51: Int;
                if (var35 == -1) {
                    var51 = owner2.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner2.get_pf();
                    var51 = pf.left + pf.wid - 1 + 1;
                }
                var var58: Float;
                var58 = var49 - var51;
                var45 = (var58 < 0.0 ? -var58 : var58);
            }
            if (var43 < var45) {
                (cast owner2 : Entity).bump(var32, 0.0, true);
            }
        }
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner3._team == null) {
            e = null;
        } else {
            var var63: tool.Team = owner3._team;
            e = var63.opponentsIterator.reset(var63);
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
        atk.setTag(2, e.getLifeRatio() < 0.5);
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess() && Std.is(e, en.Mob) && !(cast e : en.Mob).isTrashMob() && !atk.hasTag(2)) {
            this.owner.curse(1, null, true, true);
        }
    }
}

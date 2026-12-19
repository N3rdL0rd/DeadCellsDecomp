// This file has been completely decompiled.
package tool.weap;

import level.Platform;

class SpeedBlade extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
        var owner2: en.Hero = this.owner;
        var var35: Float = 0.1 * this.owner.dir;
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
        if (super.get_cycle() == 2 && super.checkGroundHit(3)) {
            var owner3: en.Hero = this.owner;
            var owner4: en.Hero = this.owner;
            this.owner._level.fx.groundStones((owner3.cx + owner3.xr) * 24.0 + this.owner.dir * 24 * 3, (owner4.cy + owner4.yr) * 24.0, null, null);
        }
        var anyHit: Bool = false;
        var owner5: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner5._team == null) {
            e = null;
        } else {
            var var94: tool.Team = owner5._team;
            e = var94.opponentsIterator.reset(var94);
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
        atk.setTag(2, super.get_curSkillInf().canCrit && this.owner.hasAnySpeedBuff());
        tool.atk.AttackUtils.hit(atk, e);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.owner.hasAnySpeedBuff()) {
            if (!this.critFeedback) {
                super.setCritFeedback(cast 99999);
            }
        } else {
            if (this.critFeedback) {
                super.stopCritFeedback();
            }
        }
    }
}

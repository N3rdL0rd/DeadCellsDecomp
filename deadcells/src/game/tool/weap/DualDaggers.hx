// This file has been completely decompiled.
package tool.weap;

import level.Platform;

class DualDaggers extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        if (super.isLastCycle()) {
            this.owner._level.viewport.bumpDir(this.owner.dir, 0.3);
        } else {
            this.owner._level.viewport.bumpDir(this.owner.dir, 0.7);
        }
        if (super.isLastCycle()) {
            this.owner._level.viewport.shakeS(0.7, 0.3, 0.35);
            var owner2: en.Hero = this.owner;
            var value: Float = 0.5 * this.owner.dir;
            if (owner2.life > 0 && !owner2.destroyed) {
                var n: Int;
                n = (value > 0.0 ? 1 : -1);
                var value2: Float;
                value2 = 0.5 + (owner2.dx + owner2.bdx + (value < 0.0 ? -value : value)) * 5.0;
                var absDiff: Float;
                if (owner2.get_pf() == null) {
                    absDiff = 0.0;
                } else {
                    var ownerCellX: Float;
                    ownerCellX = owner2.cx + owner2.xr;
                    var left: Int;
                    if (n == -1) {
                        left = owner2.get_pf().left;
                    } else {
                        var pf: Platform;
                        pf = owner2.get_pf();
                        left = pf.left + pf.wid - 1 + 1;
                    }
                    var diff: Float;
                    diff = ownerCellX - left;
                    absDiff = (diff < 0.0 ? -diff : diff);
                }
                if (value2 < absDiff) {
                    (cast owner2 : Entity).bump(value, 0.0, true);
                }
            }
        } else {
            var owner3: en.Hero = this.owner;
            var value6: Float = 0.15 * this.owner.dir;
            if (owner3.life > 0 && !owner3.destroyed) {
                var n2: Int;
                n2 = (value6 > 0.0 ? 1 : -1);
                var value7: Float;
                value7 = 0.5 + (owner3.dx + owner3.bdx + (value6 < 0.0 ? -value6 : value6)) * 5.0;
                var absDiff: Float;
                if (owner3.get_pf() == null) {
                    absDiff = 0.0;
                } else {
                    var ownerCellX: Float;
                    ownerCellX = owner3.cx + owner3.xr;
                    var left2: Int;
                    if (n2 == -1) {
                        left2 = owner3.get_pf().left;
                    } else {
                        var pf2: Platform;
                        pf2 = owner3.get_pf();
                        left2 = pf2.left + pf2.wid - 1 + 1;
                    }
                    var diff: Float;
                    diff = ownerCellX - left2;
                    absDiff = (diff < 0.0 ? -diff : diff);
                }
                if (value7 < absDiff) {
                    (cast owner3 : Entity).bump(value6, 0.0, true);
                }
            }
        }
        var anyHit: Bool = false;
        var owner4: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner4._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner4._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e2: Entity;
            e2 = e.next();
            if (super.canHit(e2, null)) {
                this.hitFromWeapon(e2);
                anyHit = true;
            }
        }
        return anyHit;
    }

    public override function set_cycle(v: Int): Int {
        if (v == 0) {
            super.stopCritFeedback();
        }
        this._cycle = v;
        return v;
    }

    public override function incrementCycle(): Void {
        super.incrementCycle();
        if (super.isLastCycle()) {
            super.setCritFeedback(cast 99999);
        }
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, super.isLastCycle());
        tool.atk.AttackUtils.hit(atk, e);
        if (super.isLastCycle()) {
            e.bump(0.8 * this.owner.dir, -0.2, null);
        }
    }
}

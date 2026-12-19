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
            var var46: Float = 0.5 * this.owner.dir;
            if (owner2.life > 0 && !owner2.destroyed) {
                var var50: Int;
                var50 = (var46 > 0.0 ? 1 : -1);
                var var58: Float;
                var58 = 0.5 + (owner2.dx + owner2.bdx + (var46 < 0.0 ? -var46 : var46)) * 5.0;
                var var60: Float;
                if (owner2.get_pf() == null) {
                    var60 = 0.0;
                } else {
                    var var64: Float;
                    var64 = owner2.cx + owner2.xr;
                    var var66: Int;
                    if (var50 == -1) {
                        var66 = owner2.get_pf().left;
                    } else {
                        var pf: Platform;
                        pf = owner2.get_pf();
                        var66 = pf.left + pf.wid - 1 + 1;
                    }
                    var var73: Float;
                    var73 = var64 - var66;
                    var60 = (var73 < 0.0 ? -var73 : var73);
                }
                if (var58 < var60) {
                    (cast owner2 : Entity).bump(var46, 0.0, true);
                }
            }
        } else {
            var owner3: en.Hero = this.owner;
            var var82: Float = 0.15 * this.owner.dir;
            if (owner3.life > 0 && !owner3.destroyed) {
                var var87: Int;
                var87 = (var82 > 0.0 ? 1 : -1);
                var var97: Float;
                var97 = 0.5 + (owner3.dx + owner3.bdx + (var82 < 0.0 ? -var82 : var82)) * 5.0;
                var var100: Float;
                if (owner3.get_pf() == null) {
                    var100 = 0.0;
                } else {
                    var var104: Float;
                    var104 = owner3.cx + owner3.xr;
                    var var107: Int;
                    if (var87 == -1) {
                        var107 = owner3.get_pf().left;
                    } else {
                        var pf2: Platform;
                        pf2 = owner3.get_pf();
                        var107 = pf2.left + pf2.wid - 1 + 1;
                    }
                    var var116: Float;
                    var116 = var104 - var107;
                    var100 = (var116 < 0.0 ? -var116 : var116);
                }
                if (var97 < var100) {
                    (cast owner3 : Entity).bump(var82, 0.0, true);
                }
            }
        }
        var anyHit: Bool = false;
        var owner4: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner4._team == null) {
            e = null;
        } else {
            var var123: tool.Team = owner4._team;
            e = var123.opponentsIterator.reset(var123);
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

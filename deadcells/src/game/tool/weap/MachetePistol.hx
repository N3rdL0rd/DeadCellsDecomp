// This file has been completely decompiled.
package tool.weap;

import level.Platform;

class MachetePistol extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        if (super.isLastCycle()) {
            this.owner._level.viewport.bumpDir(-this.owner.dir, 1.25);
            this.owner._level.viewport.shakeS(0.5, 0.8, 0.4);
            var owner2: en.Hero = this.owner;
            var value: Float = 0.1 * -this.owner.dir;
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
            this.owner._level.viewport.bumpDir(-this.owner.dir, 0.65);
        }
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner3._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner3._team;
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
        return super.set_cycle(v);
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
        atk.setTag(7, super.isLastCycle());
        if (Std.is(e, en.Mob) && super.isLastCycle()) {
            (cast e : en.Mob).onBodyPartCreated = function(bodyParts: Array<en.BodyPart>) {
                for (parts in bodyParts) {
                    var owner = this.owner;
                    parts.dx = (e == null ? owner.dir : ((owner.cx + owner.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1)) * cast(this.itemInf.props.distance, Float) * (0.07 + Math.random() * 0.07999999999999999);
                }
            };
        }
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess() && super.isLastCycle()) {
            var value: Float = cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir;
            e.bump(value, -0.2, null);
            var duration = super.get_curSkillInf().props.duration2;
            e.setAffectS(8, cast(duration, Float));
            var fireDmg: Float = this.owner.getDoTValue(this.item, this.itemInf.props.dps2, e, null);
            e.setAffectS(88, cast(this.itemInf.props.duration, Float), fireDmg, null);
        }
    }
}

class Pistol extends tool.weap.MachetePistol {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        super.setCritFeedback(cast 99999);
    }
}

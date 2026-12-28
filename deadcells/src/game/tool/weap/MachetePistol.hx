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
            var var40: Float = 0.1 * -this.owner.dir;
            if (owner2.life > 0 && !owner2.destroyed) {
                var var44: Int;
                var44 = (var40 > 0.0 ? 1 : -1);
                var var52: Float;
                var52 = 0.5 + (owner2.dx + owner2.bdx + (var40 < 0.0 ? -var40 : var40)) * 5.0;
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
        } else {
            this.owner._level.viewport.bumpDir(-this.owner.dir, 0.65);
        }
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner3._team == null) {
            e = null;
        } else {
            var var80: tool.Team = owner3._team;
            e = var80.opponentsIterator.reset(var80);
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
            (cast e : en.Mob).onBodyPartCreated = function(parts: Array<en.BodyPart>) {
                for (part in parts) {
                    var owner = this.owner;
                    part.dx = (e == null ? owner.dir : ((owner.cx + owner.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1)) * cast(this.itemInf.props.distance, Float) * (0.07 + Math.random() * 0.07999999999999999);
                }
            };
        }
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess() && super.isLastCycle()) {
            var var37: Float = cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir;
            e.bump(var37, -0.2, null);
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

// This file has been completely decompiled.
package tool.weap;

import level.Platform;

class ElbowBlades extends tool.Cooldown.Weapon {
    public var firstHitSuccess: Bool;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.firstHitSuccess = false;
        super(o, i);
        var firstSkillChargeStart: ((Float) -> Void) = function(speedCoef: Float) {
        this.owner.dx = this.owner.dir * speedCoef;
        this.owner.frict = 1.0;
        this.owner.bumpFrict = 1.0;
        this.owner.hasRepelling = false;
        this.owner.bdx = 0.0;
    };
        var restoreFriction: (Void -> Void) = function() {
        this.owner.frict = 0.3;
        this.owner.bumpFrict = 0.82;
        this.owner.hasRepelling = true;
    };
        restoreFriction();
        this.skills[0].dynOnChargeStart = () -> firstSkillChargeStart(0.6);
        this.skills[0].dynOnChargeComplete = () -> restoreFriction();
        this.skills[0].dynOnInterrupt = (r) -> restoreFriction();
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.3);
        var owner2: en.Hero = this.owner;
        var ownerDir: Int = this.owner.dir;
        var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
        var value: Float = ownerDir * propsBump;
        if (owner2.life > 0 && !owner2.destroyed) {
            var n: Int = (value > 0.0 ? 1 : -1);
            var value2: Float = 0.5 + (owner2.dx + owner2.bdx + (value < 0.0 ? -value : value)) * 5.0;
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
        var anyHit: Bool = false;
        if (super.get_cycle() == 0) {
            this.firstHitSuccess = false;
        }
        var owner3: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner3._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner3._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e: Entity = e.next();
            if (!super.canHit(e, null)) {
                continue;
            }
            this.hitFromWeapon(e);
            anyHit = true;
        }
        if (super.get_cycle() == 0 && !anyHit) {
            super.stopCritFeedback();
        }
        return anyHit;
    }

    public override function set_cycle(v: Int): Int {
        if (this.item.hasAffix("Lacerator")) {
            v = 0;
        }
        if (v == 0) {
            super.setCritFeedback(cast 99999);
        }
        this._cycle = v;
        return v;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        if (super.get_cycle() == 0 || this.firstHitSuccess) {
            atk.addTag(2);
        }
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess()) {
            if (super.get_cycle() == 0) {
                this.firstHitSuccess = true;
            }
            e.bump(this.owner.dir * cast(super.get_curSkillInf().props.bump, Float) * 0.5, 0.0, null);
        } else {
            if (super.get_cycle() == 0) {
                super.stopCritFeedback();
            }
        }
    }

    public override function autoAim(): Bool {
        if (super.get_cycle() == 0) {
            return false;
        }
        return super.autoAim();
    }
}

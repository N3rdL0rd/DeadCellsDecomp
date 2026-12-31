// This file has been completely decompiled.
package tool.weap;

import level.Platform;

class Rapier extends tool.Cooldown.Weapon {
    public var canCrit: Bool;

    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.owner.heroSignals.attackDealtSignal.add(this.onOwnerAttackResultDealt, null, null, null);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
        var owner2: en.Hero = this.owner;
        var value: Float = 0.1 * this.owner.dir;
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
        this.canCrit = false;
        if (this.owner.cd.has("rapierRollCrit")) {
            this.canCrit = true;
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

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        if (this.owner.cd.has("rapierParryCrit") || this.owner.cd.has("rapierRollCrit")) {
            this.canCrit = true;
        }
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, this.canCrit);
        tool.atk.AttackUtils.hit(atk, e);
    }

    public function onOwnerAttackResultDealt(a: tool.atk.AttackData, target: Entity): Void {
        if (a.isSuccess() && a.hasTag(13)) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            ownerCd.setF("rapierParryCrit", cast(this.itemInf.props.duration, Float) * this.owner.cd.baseFps, false);
            super.setCritFeedback(this.itemInf.props.duration);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.owner.affects[3].length > 0) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            ownerCd.setF("rapierRollCrit", cast(this.itemInf.props.duration, Float) * this.owner.cd.baseFps, false);
            super.setCritFeedback(this.itemInf.props.duration);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        this.owner.heroSignals.attackDealtSignal.remove(this.onOwnerAttackResultDealt);
    }
}

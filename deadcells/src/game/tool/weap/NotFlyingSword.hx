// This file has been completely decompiled.
package tool.weap;

import level.Platform;

class NotFlyingSword extends tool.Cooldown.Weapon {
    public var swordPet: en.pet.FlyingSword;

    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.swordPet = (pr.Level.inlineL41(this.owner._level.entitiesByClass, 43084) : Array<en.pet.FlyingSword>)[0];
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
        var owner2: en.Hero = this.owner;
        var value: Float = cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var n: Int = (value > 0.0 ? 1 : -1);
            var value2: Float = 0.5 + (owner2.dx + owner2.bdx + (value < 0.0 ? -value : value)) * 5.0;
            var value3: Float;
            if (owner2.get_pf() == null) {
                value3 = 0.0;
            } else {
                var value4: Float;
                value4 = owner2.cx + owner2.xr;
                var left: Int;
                if (n == -1) {
                    left = owner2.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner2.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var value5: Float;
                value5 = value4 - left;
                value3 = (value5 < 0.0 ? -value5 : value5);
            }
            if (value2 < value3) {
                (cast owner2 : Entity).bump(value, 0.0, true);
            }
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
            var e1: Entity;
            e1 = e.next();
            if (super.canHit(e1, null)) {
                anyHit = true;
                this.hitFromWeapon(e1);
            }
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var isCritical: Bool = e.affects[126].length > 0;
        atk.setTag(2, isCritical);
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess() && Std.is(e, en.Mob)) {
            if (isCritical) {
                var affectInfoToRemove: { var a: Int; var t: Float; var uniqId: Int; var val: Float; };
                affectInfoToRemove = e.getShortestAffect(126, null);
                if (affectInfoToRemove != null) {
                    e.removeAffects(affectInfoToRemove);
                }
            }
            if (e.countAffect(127) < cast(this.itemInf.props.maxNumberOfMarks, Int)) {
                e.setAffectS(127, cast(this.itemInf.props.duration, Float), 0.0, null);
            }
            var isFullMark: Bool = e.countAffect(127) >= cast(this.itemInf.props.maxNumberOfMarks, Int);
            if (this.swordPet != null) {
                this.swordPet.parentHitTarget(isCritical, isFullMark);
            }
        }
    }
}

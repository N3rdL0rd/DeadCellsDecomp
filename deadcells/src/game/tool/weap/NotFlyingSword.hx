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
        var var48: Float;
        var var52: Float;
        var var54: Int;
        var pf: Platform;
        var var61: Float;
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
        var owner2: en.Hero = this.owner;
        var var35: Float = cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var var38: Int = (var35 > 0.0 ? 1 : -1);
            var var46: Float = 0.5 + (owner2.dx + owner2.bdx + (var35 < 0.0 ? -var35 : var35)) * 5.0;
            if (owner2.get_pf() == null) {
                var48 = 0.0;
            } else {
                var52 = owner2.cx + owner2.xr;
                if (var38 == -1) {
                    var54 = owner2.get_pf().left;
                } else {
                    pf = owner2.get_pf();
                    var54 = pf.left + pf.wid - 1 + 1;
                }
                var61 = var52 - var54;
                var48 = (var61 < 0.0 ? -var61 : var61);
            }
            if (var46 < var48) {
                owner2.bump(var35, 0.0, true);
            }
        }
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        if (owner3._team == null) {
            e = null;
        } else {
            var var66: tool.Team = owner3._team;
            e = var66.opponentsIterator.reset(var66);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (super.canHit(e1, null)) {
                anyHit = true;
                this.hitFromWeapon(e1);
            }
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        var affectInfoToRemove: { var a: Int; var t: Float; var uniqId: Int; var val: Float; };
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var isCritical: Bool = e.affects[126].length > 0;
        atk.setTag(2, isCritical);
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess() && Std.is(e, en.Mob)) {
            if (isCritical) {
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

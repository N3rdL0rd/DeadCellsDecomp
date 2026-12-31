// This file has been completely decompiled.
package tool.weap;

import level.Platform;

class EvilSword extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        if (this.item.hasAffix("TrueEvil") && i != this.owner.inventory.getBackpackWeapon()) {
            this.owner.weaponsManager.addWeaponLock("evilSword", (i.posID == 0 ? 1 : 0));
            this.owner.activeSkillsManager.addSkillLock("evilSword");
        }
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.item.hasAffix("TrueEvil")) {
            this.owner.weaponsManager.removeWeaponLock("evilSword");
            this.owner.activeSkillsManager.removeSkillLock("evilSword");
        }
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, cast 1);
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
                anyHit = true;
                this.hitFromWeapon(e2);
            }
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, super.get_curSkillInf().canCrit);
        if (this.item.hasAffix("TrueEvil")) {
            atk.dmgMultiplier *= cast((cast Data.affix.byId.get("TrueEvil") : Rows.AffixRow).props.prct, Float);
        }
        tool.atk.AttackUtils.hit(atk, e);
        if (super.isLastCycle()) {
            var f: Float = e.getDiminishingFactor(35, 5, 10, null);
            e.bump(0.3 * this.owner.dir * f, 0.0, null);
        }
    }
}

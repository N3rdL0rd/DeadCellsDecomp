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
        var var32: Float = 0.1 * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var var36: Int = (var32 > 0.0 ? 1 : -1);
            var var44: Float = 0.5 + (owner2.dx + owner2.bdx + (var32 < 0.0 ? -var32 : var32)) * 5.0;
            var var46: Float;
            if (owner2.get_pf() == null) {
                var46 = 0.0;
            } else {
                var var50: Float;
                var50 = owner2.cx + owner2.xr;
                var var52: Int;
                if (var36 == -1) {
                    var52 = owner2.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner2.get_pf();
                    var52 = pf.left + pf.wid - 1 + 1;
                }
                var var59: Float;
                var59 = var50 - var52;
                var46 = (var59 < 0.0 ? -var59 : var59);
            }
            if (var44 < var46) {
                (cast owner2 : Entity).bump(var32, 0.0, true);
            }
        }
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner3._team == null) {
            e = null;
        } else {
            var var64: tool.Team = owner3._team;
            e = var64.opponentsIterator.reset(var64);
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

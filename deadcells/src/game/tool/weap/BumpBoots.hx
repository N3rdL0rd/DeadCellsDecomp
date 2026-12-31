// This file has been completely decompiled.
package tool.weap;

import level.Platform;

class BumpBoots extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, cast 1);
        var owner2: en.Hero = this.owner;
        var value: Float = 0.2 * this.owner.dir;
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
                this.hitFromWeapon(e2);
                anyHit = true;
            }
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess() && Std.is(e, en.Mob)) {
            e.setAffectS(17, 3.0);
            e.setAffectS(65, 5.0);
            var item: tool.InventItem = this.item;
            var scaleHeroValueToTier: Float = Const.scaleHeroValueToTier(item.getItemData().props.power2, this.owner.getRelevantTierFor(this.item));
            scaleHeroValueToTier *= 1.0 + this.item.getDamageBonus();
            e.setAffectS(104, 0.66, scaleHeroValueToTier, null);
        }
        if (atk.isSuccess() && Std.is(e, en.Mob) && (cast e : en.Mob).hasSkillCharging()) {
            if (e.affects[8].length <= 0) {
                var sec: Float;
                sec = cast(super.get_curSkillInf().props.duration, Float) * e.getDiminishingFactor(34, 1, 8, null);
                e.setAffectS(8, sec);
            }
        }
        if (super.isLastCycle() && Std.is(e, en.Mob)) {
            e.setAffectS(74, 0.1);
        }
        if (atk.hasAffix("SuperBump")) {
            e.bump(cast(super.get_curSkillInf().props.bump, Float) * cast((cast Data.affix.byId.get("SuperBump") : Rows.AffixRow).props.multiplier, Float) * this.owner.dir, -0.37 * cast((cast Data.affix.byId.get("SuperBump") : Rows.AffixRow).props.radius, Float), null);
        } else {
            e.bump(cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir, -0.37, null);
        }
    }
}

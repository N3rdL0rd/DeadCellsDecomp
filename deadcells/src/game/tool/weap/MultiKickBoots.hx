// This file has been completely decompiled.
package tool.weap;

import level.Platform;

class MultiKickBoots extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        var bump: Null<Float>;
        var props: Rows.StrikeRowProps = super.get_curSkillInf().props;
        bump = (props.bump != null ? super.get_curSkillInf().props.bump : cast 0);
        this.owner._level.viewport.bumpDir(this.owner.dir, cast 1);
        {
        var owner2: en.Hero = this.owner;
        var value: Float = (super.isLastCycle() ? 0.5 : 0.75) * cast(bump, Float) * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var n: Int = (value > 0.0 ? 1 : -1);
            var value2: Float = 0.5 + (owner2.dx + owner2.bdx + (value < 0.0 ? -value : value)) * 5.0;
            var absDiff: Float;
            if (owner2.get_pf() == null) {
                absDiff = 0.0;
            } else {
                var ownerCellX: Float = owner2.cx + owner2.xr;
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
        var e2: Entity;
        while (e.hasNext()) {
            e2 = e.next();
            if (super.canHit(e2, null)) {
                this.hitFromWeapon(e2);
                anyHit = true;
            }
        }
        if (super.isLastCycle()) {
            var fx2: Fx = this.owner._level.fx;
            var area: tool.Area = (this.areas != null ? this.areas[super.get_cycle()] : null);
            var value6: Float;
            if (area.relativeTo == null) {
                value6 = area.x;
            } else {
                var relativeTo2: Entity;
                relativeTo2 = area.relativeTo;
                value6 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + area.x * area.relativeTo.dir;
            }
            var area2: tool.Area = (this.areas != null ? this.areas[super.get_cycle()] : null);
            var value7: Float;
            if (area2.relativeTo == null) {
                value7 = area2.y;
            } else {
                if (area2.relativeTo.affects[0].length > 0) {
                    var relativeTo3: Entity;
                    relativeTo3 = area2.relativeTo;
                    value7 = (relativeTo3.cy + relativeTo3.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                } else {
                    var relativeTo4: Entity;
                    relativeTo4 = area2.relativeTo;
                    value7 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - relativeTo4.hei * 0.5 + area2.y;
                }
            }
            fx2.kickShockWave(value6, value7, ((this.areas != null ? this.areas[super.get_cycle()] : null)).widPx / 24.0 * 24.0 * 0.5, cast(super.get_curSkillInf().fxProps.fxInnerColor, Int));
            var owner4: en.Hero = this.owner;
            if (owner4._team == null) {
                e = null;
            } else {
                var team2: tool.Team;
                team2 = owner4._team;
                e = team2.opponentsIterator.reset(team2);
            }
            while (e.hasNext()) {
                e2 = e.next();
                if (super.canHit(e2, null)) {
                    e2.setAffectS(17, 3.0);
                    e2.setAffectS(104, 0.66, Const.scaleHeroValueToTier(this.itemInf.props.power2, this.owner.getRelevantTierFor(this.item)) * (1.0 + this.item.getDamageBonus()), null);
                    var owner5: en.Hero;
                    owner5 = this.owner;
                    var bump2: Float;
                    bump2 = cast(bump, Float);
                    var dir: Int = (e2 == null ? owner5.dir : ((owner5.cx + owner5.xr) * 24.0 > (e2.cx + e2.xr) * 24.0 ? -1 : 1));
                    var value8: Float;
                    value8 = bump2 * dir * e2.getDiminishingFactor(42, 5, 40, null);
                    e2.bump(value8, 0.0, null);
                }
            }
            this.owner.tryToKickGrenades((this.areas != null ? this.areas[super.get_cycle()] : null), this.item, (0.85 + Math.random() * 0.29999999999999993) * cast(bump, Float), this.owner.getRelevantTierFor(this.item), null, null);
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var bump: Null<Float>;
        bump = (super.get_curSkillInf().props.bump != null ? super.get_curSkillInf().props.bump : cast 0);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        tool.atk.AttackUtils.hit(atk, e);
        if (!super.isLastCycle()) {
            var owner2: en.Hero = this.owner;
            e.bump((cast(bump, Float) * ((e == null ? owner2.dir : ((owner2.cx + owner2.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1))) * e.getDiminishingFactor(42, 5, 40, null)), (bump != (cast 0) ? -0.15 : 0.0), null);
        } else {
            if (atk.hasAffix("SuperBump")) {
                e.bump(((cast(bump, Float) * cast((cast Data.affix.byId.get("SuperBump") : Rows.AffixRow).props.multiplier, Float)) * ({ var owner3: en.Hero = this.owner; (e == null ? owner3.dir : ((owner3.cx + owner3.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1)); }) * e.getDiminishingFactor(42, 5, 40, null)), ((bump != (cast 0) ? -0.15 : 0.0) * cast((cast Data.affix.byId.get("SuperBump") : Rows.AffixRow).props.radius, Float)), null);
            }
        }
        if (atk.isSuccess() && super.get_curSkillInf().props.duration != null) {
            e.setAffectS(8, cast(super.get_curSkillInf().props.duration, Float) * e.getDiminishingFactor(42, 5, 40, null));
        }
    }
}

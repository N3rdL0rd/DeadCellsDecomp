// This file has been completely decompiled.
package tool.weap;

import level.Platform;

class Burner extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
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
        if ((super.get_cycle() : Int) % 2 != 0) {
            var owner3: en.Hero = this.owner;
            var owner4: en.Hero = this.owner;
            this.owner._level.fx.fireEmber((owner3.cx + owner3.xr) * 24.0 + this.owner.dir * 50, (owner4.cy + owner4.yr) * 24.0 - owner4.hei * 0.5 - 10.0, this.owner.dir, 25.0, 40.0);
        } else {
            var owner5: en.Hero = this.owner;
            var owner6: en.Hero = this.owner;
            this.owner._level.fx.fireEmber((owner5.cx + owner5.xr) * 24.0 + this.owner.dir * 50, (owner6.cy + owner6.yr) * 24.0 - owner6.hei * 0.5 - 10.0, this.owner.dir, 15.0, 12.0);
        }
        var item: tool.InventItem = this.item;
        var inf: Rows.ItemRow2 = item.getItemData();
        var anyHit: Bool = false;
        var owner7: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner7._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner7._team;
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
        var props: Rows.StrikeRowProps = super.get_curSkillInf().props;
        if (props.range != null) {
            var r: Int = Std.int(cast(super.get_curSkillInf().props.range, Float));
            var n2: Int = r + 1;
            for (d in -r...n2) {
                if (this.owner.sightCheckCase(this.owner.cx + this.owner.dir * 3 + d, this.owner.cy, false, null)) {
                    this.owner._level.addAreaAffectS(this.owner.cx + this.owner.dir * 3 + d, this.owner.cy, (0.8 + Math.random() * 0.3999999999999999) * cast(super.get_curSkillInf().props.aoeDuration, Float), 88, cast(inf.props.duration, Float), Const.scaleHeroValueToTier(inf.props.dps, this.owner.getRelevantTierFor(this.item)) * (1.0 + this.item.getDamageBonus()), cast this.item.affixes);
                }
            }
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        var item: tool.InventItem = this.item;
        var inf: Rows.ItemRow2 = item.getItemData();
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess()) {
            var dotDmg: Float = this.owner.getDoTValue(this.item, inf.props.dps, e, this);
            e.setAffectS(88, cast(inf.props.duration, Float), dotDmg, null);
        }
    }
}

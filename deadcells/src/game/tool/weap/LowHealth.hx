// This file has been completely decompiled.
package tool.weap;

import level.Platform;

class LowHealth extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public function checkCondition(): Bool {
        var item: tool.InventItem = this.item;
        var prct: Null<Float> = item.getItemData().props.prct;
        var lifeRatio: Float = this.owner.getLifeRatio();
        return cast(prct, Float) >= lifeRatio || this.owner._level.game.data.heroInfection / this.owner.getInfectionMax() >= prct;
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.3);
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
        atk.setTag(2, this.checkCondition());
        var item2: tool.InventItem = this.item;
        var value: Float = cast(item2.getItemData().props.limit, Float) * atk.critMul;
        var item3: tool.InventItem = this.item;
        atk.critMul = value + cast(item3.getItemData().props.buff, Float) * this.owner.getLifeRatio();
        tool.atk.AttackUtils.hit(atk, e);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.checkCondition()) {
            if (!this.critFeedback) {
                super.setCritFeedback(null);
            }
        } else {
            if (this.critFeedback) {
                super.stopCritFeedback();
            }
        }
    }
}

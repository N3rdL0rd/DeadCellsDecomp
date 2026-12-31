// This file has been completely decompiled.
package tool.weap;

import level.Platform;

class CupidityDagger extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.owner.heroSignals.moneyGainedSignal.add(this.onOwnerGainedMoney, null, null, null);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.65);
        var owner2: en.Hero = this.owner;
        var value: Float = (super.isLastCycle() ? 0.35 : 0.2) * this.owner.dir;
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
        atk.setTag(2, super.get_curSkillInf().canCrit && this.owner.cd.has("goldDaggerCrit"));
        tool.atk.AttackUtils.hit(atk, e);
        e.bump(this.owner.dir * cast(super.get_curSkillInf().props.bump, Float), 0.0, null);
        if (super.isLastCycle()) {
            if (Std.is(e, en.Mob) && e.life <= 0 && this.item.hasAffix("GoldRain")) {
                this.dropAdditionalGold((cast e : en.Mob));
            }
            e.bump(0.0, -cast(super.get_curSkillInf().props.bump, Float), null);
            this.owner._level.viewport.shakeS(0.0, 0.8, 0.4);
        }
    }

    public function dropAdditionalGold(m: en.Mob): Void {
        if (m.cd.has("suicided") || m.isTrashMob()) {
            return;
        }
        var inf: Rows.AffixRow = Data.affix.byId.get("GoldRain");
        var doDrop: ((Int, Float) -> Void) = (amount2, speed) -> {
        var droppedGold: en.Loot = en.Loot.create(LootType.MoneyGoldCombo(amount2), this.owner._level, m.cx, m.cy);
        droppedGold.dy = Math.random() * speed * (Std.random(2) * 2 - 1);
        droppedGold.dx = Math.random() * speed * (Std.random(2) * 2 - 1);
        return;
    };
        var goldAmount: Null<Int> = inf.props.count;
        var speed: Int = 1;
        var totalDropped: Int = 0;
        var dropNumber: Int = Std.int(cast(inf.props.count, Int) / 10.0);
        var i: Int = 0;
        var prevDropNumber: Int = dropNumber - 1;
        while (i < prevDropNumber) {
            i++;
            var droppedAmount: Int = Math.floor(cast(goldAmount, Int) / dropNumber);
            totalDropped += droppedAmount;
            doDrop(droppedAmount, speed);
        }
        if (cast(goldAmount, Int) - totalDropped > 0) {
            doDrop(cast(goldAmount, Int) - totalDropped, speed);
        }
    }

    public function onOwnerGainedMoney(v: Int): Void {
        var ownerCd: tool.Cooldown = this.owner.cd;
        ownerCd.setF("goldDaggerCrit", cast(this.itemInf.props.duration, Float) * this.owner.cd.baseFps, false);
        super.setCritFeedback(this.itemInf.props.duration);
    }

    public override function dispose(): Void {
        super.dispose();
        this.owner.heroSignals.moneyGainedSignal.remove(this.onOwnerGainedMoney);
    }
}

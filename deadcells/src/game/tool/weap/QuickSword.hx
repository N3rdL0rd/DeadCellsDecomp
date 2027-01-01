// This file has been completely decompiled.
package tool.weap;

import level.Platform;

class QuickSword extends tool.Weapon {
    public var chainHits: Int;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.chainHits = 0;
        super(o, i);
        this.owner.heroSignals.damagedSignal.add(this.onOwnerDamaged, null, null, null);
    }

    public override function dispose(): Void {
        super.dispose();
        this.owner.heroSignals.damagedSignal.remove(this.onOwnerDamaged);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        if (!this.cd.has("quickSwordCombo")) {
            this.chainHits = 0;
        }
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.3);
        var props: Data.Weapon_strikeChain_props = super.get_curSkillInf().props;
        if (props.bump != null) {
            var owner2: en.Hero = this.owner;
            var ownerDir: Int = this.owner.dir;
            var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
            var value: Float = ownerDir * propsBump;
            if (owner2.life > 0 && !owner2.destroyed) {
                var n: Int;
                n = (value > 0.0 ? 1 : -1);
                var value2: Float;
                value2 = 0.5 + (owner2.dx + owner2.bdx + (value < 0.0 ? -value : value)) * 5.0;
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
        var value: Float = this.chainHits / cast(this.itemInf.props.count, Int);
        atk.dmgMultiplier += cast(this.itemInf.props.prct, Float) * (value < 0.0 ? 0.0 : (value > 1.0 ? 1.0 : value));
        atk.setTag(2, super.get_curSkillInf().canCrit && this.chainHits > cast(this.itemInf.props.count, Int));
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess()) {
            this.chainHits++;
            var cd2: tool.Cooldown = this.cd;
            cd2.setF("quickSwordCombo", cast(this.itemInf.props.duration, Float) * this.cd.baseFps, false);
            if (this.chainHits > cast(this.itemInf.props.count, Int)) {
                super.setCritFeedback(this.itemInf.props.duration);
            }
        }
    }

    public function onOwnerDamaged(a: tool.atk.AttackData): Void {
        if (a.isSuccess()) {
            this.chainHits = 0;
            var cd2: tool.Cooldown = this.cd;
            cd2.unset("quickSwordCombo");
            super.stopCritFeedback();
        }
    }
}

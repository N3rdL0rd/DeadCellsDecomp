// This file has been completely decompiled.
package tool.weap;

import level.Platform;

class GiantKiller extends tool.Cooldown.Weapon {
    public var godSlayerBuff: Float;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.godSlayerBuff = 0.0;
        super(o, i);
        this.owner.heroSignals.attackReceivedSignal.add(this.onOwnerAttackResultReceived, null, null, null);
    }

    public override function dispose(): Void {
        super.dispose();
        this.owner.heroSignals.attackReceivedSignal.remove(this.onOwnerAttackResultReceived);
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: Rows.StrikeRow): Void {
        super.dynOnAttackAnim(s, cinf);
        var props: Rows.StrikeRowProps = super.get_curSkillInf().props;
        if (props.bump != null && !super.isLastCycle()) {
            var owner: en.Hero = this.owner;
            var ownerDir: Int = this.owner.dir;
            var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
            var value: Float = ownerDir * propsBump;
            if (owner.life > 0 && !owner.destroyed) {
                var n: Int;
                n = (value > 0.0 ? 1 : -1);
                var value2: Float;
                value2 = 0.5 + (owner.dx + owner.bdx + (value < 0.0 ? -value : value)) * 5.0;
                var absDiff: Float;
                if (owner.get_pf() == null) {
                    absDiff = 0.0;
                } else {
                    var ownerCellX: Float;
                    ownerCellX = owner.cx + owner.xr;
                    var left: Int;
                    if (n == -1) {
                        left = owner.get_pf().left;
                    } else {
                        var pf: Platform;
                        pf = owner.get_pf();
                        left = pf.left + pf.wid - 1 + 1;
                    }
                    var diff: Float;
                    diff = ownerCellX - left;
                    absDiff = (diff < 0.0 ? -diff : diff);
                }
                if (value2 < absDiff) {
                    (cast owner : Entity).bump(value, 0.0, true);
                }
            }
        }
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.3);
        var props: Rows.StrikeRowProps = super.get_curSkillInf().props;
        if (props.bump != null && super.isLastCycle()) {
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
        var flag: Bool;
        if (Std.is(e, en.Mob)) {
            if (!(cast e : en.Mob).elite) {
                var mob: en.Mob;
                mob = (cast e : en.Mob);
                if (mob._infos == null) {
                    mob._infos = Data.mob.byId.get(mob.type);
                }
                flag = mob._infos.genTags & (1 << (2 : UInt)) != 0;
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        atk.setTag(2, flag);
        if (this.item.hasAffix("GodSlayer") && super.isLastCycle()) {
            atk.dmgMultiplier += this.godSlayerBuff;
        }
        tool.atk.AttackUtils.hit(atk, e);
        e.bump((this.owner.dir : Float) * cast(super.get_curSkillInf().props.bump, Float) * (atk.isSuccess() ? 1.0 : 0.5), 0.0, null);
        if (this.item.hasAffix("GodSlayer") && super.isLastCycle() && atk.isSuccess()) {
            this.godSlayerBuff += cast((cast Data.affix.byId.get("GodSlayer") : Rows.AffixRow).props.multiplier, Float);
            var cd2: tool.Cooldown = this.cd;
            var cd3: tool.Cooldown = this.cd;
            cd2.setF("godSlayerBuff", cast((cast Data.affix.byId.get("GodSlayer") : Rows.AffixRow).props.duration, Float) * cd3.baseFps, false);
        }
    }

    public function resetGodSlayerBuff(): Void {
        this.godSlayerBuff = 0.0;
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        if (k == "godSlayerBuff") {
            this.resetGodSlayerBuff();
        }
    }

    public function onOwnerAttackResultReceived(a: tool.atk.AttackData): Void {
        if (a.isSuccess()) {
            this.resetGodSlayerBuff();
        }
    }
}

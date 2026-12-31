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
        var props2: Rows.StrikeRowProps = super.get_curSkillInf().props;
        if (props2.bump != null && !super.isLastCycle()) {
            var owner2: en.Hero = this.owner;
            var ownerDir: Int = this.owner.dir;
            var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
            var var26: Float = ownerDir * propsBump;
            if (owner2.life > 0 && !owner2.destroyed) {
                var var29: Int;
                var29 = (var26 > 0.0 ? 1 : -1);
                var var37: Float;
                var37 = 0.5 + (owner2.dx + owner2.bdx + (var26 < 0.0 ? -var26 : var26)) * 5.0;
                var var39: Float;
                if (owner2.get_pf() == null) {
                    var39 = 0.0;
                } else {
                    var var43: Float;
                    var43 = owner2.cx + owner2.xr;
                    var var45: Int;
                    if (var29 == -1) {
                        var45 = owner2.get_pf().left;
                    } else {
                        var pf: Platform;
                        pf = owner2.get_pf();
                        var45 = pf.left + pf.wid - 1 + 1;
                    }
                    var var52: Float;
                    var52 = var43 - var45;
                    var39 = (var52 < 0.0 ? -var52 : var52);
                }
                if (var37 < var39) {
                    (cast owner2 : Entity).bump(var26, 0.0, true);
                }
            }
        }
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.3);
        var props2: Rows.StrikeRowProps = super.get_curSkillInf().props;
        if (props2.bump != null && super.isLastCycle()) {
            var owner2: en.Hero = this.owner;
            var ownerDir: Int = this.owner.dir;
            var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
            var var39: Float = ownerDir * propsBump;
            if (owner2.life > 0 && !owner2.destroyed) {
                var var42: Int;
                var42 = (var39 > 0.0 ? 1 : -1);
                var var50: Float;
                var50 = 0.5 + (owner2.dx + owner2.bdx + (var39 < 0.0 ? -var39 : var39)) * 5.0;
                var var52: Float;
                if (owner2.get_pf() == null) {
                    var52 = 0.0;
                } else {
                    var var56: Float;
                    var56 = owner2.cx + owner2.xr;
                    var var58: Int;
                    if (var42 == -1) {
                        var58 = owner2.get_pf().left;
                    } else {
                        var pf: Platform;
                        pf = owner2.get_pf();
                        var58 = pf.left + pf.wid - 1 + 1;
                    }
                    var var65: Float;
                    var65 = var56 - var58;
                    var52 = (var65 < 0.0 ? -var65 : var65);
                }
                if (var50 < var52) {
                    (cast owner2 : Entity).bump(var39, 0.0, true);
                }
            }
        }
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner3._team == null) {
            e = null;
        } else {
            var var70: tool.Team = owner3._team;
            e = var70.opponentsIterator.reset(var70);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1);
                anyHit = true;
            }
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var var17: Bool;
        if (Std.is(e, en.Mob)) {
            if (!(cast e : en.Mob).elite) {
                var var38: en.Mob;
                var38 = (cast e : en.Mob);
                if (var38._infos == null) {
                    var38._infos = Data.mob.byId.get(var38.type);
                }
                var17 = var38._infos.genTags & (1 << (2 : UInt)) != 0;
            } else {
                var17 = true;
            }
        } else {
            var17 = false;
        }
        atk.setTag(2, var17);
        if (this.item.hasAffix("GodSlayer") && super.isLastCycle()) {
            atk.dmgMultiplier += this.godSlayerBuff;
        }
        tool.atk.AttackUtils.hit(atk, e);
        e.bump((this.owner.dir : Float) * cast(super.get_curSkillInf().props.bump, Float) * (atk.isSuccess() ? 1.0 : 0.5), 0.0, null);
        if (this.item.hasAffix("GodSlayer") && super.isLastCycle() && atk.isSuccess()) {
            this.godSlayerBuff += cast((cast Data.affix.byId.get("GodSlayer") : Rows.AffixRow).props.multiplier, Float);
            var cd2: tool.Cooldown = this.cd;
            var cd3: tool.Cooldown = this.cd;
            cd2._setF(1547698176, cast((cast Data.affix.byId.get("GodSlayer") : Rows.AffixRow).props.duration, Float) * cd3.baseFps, false);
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

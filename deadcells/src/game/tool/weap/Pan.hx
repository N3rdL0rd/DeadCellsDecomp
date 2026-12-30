// This file has been completely decompiled.
package tool.weap;

import level.Platform;
import libs.heaps.slib.AnimManager;

class Pan extends tool.Cooldown.Weapon {
    public var oneCrit: Bool;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.oneCrit = false;
        super(o, i);
    }

    public override function dynOnFxFrame(s: tool.Weapon.WeaponSkill, cinf: Rows.StrikeRow): Void {
        if (!this.disableSounds && !this.customSoundManagement) {
            super.playReleaseSfx(null, null);
        }
        if (cinf.fxId != null) {
            this.owner._level.fx.playWeaponAnim(this.owner, super.get_curSkillInf(), super.get_curSkill().getCastSpeed(), null, super.get_curSkillInf().props.color, super.get_curSkillInf().props.color2);
        }
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: Rows.StrikeRow): Void {
        if (cinf.animId != null) {
            var a: AnimManager = this.owner.spr.get_anim().play(cinf.animId, null, null).stopOnLastFrame();
            var var13: Float;
            if (cinf.animSpd != null) {
                var cinfAnimSpd: Float;
                cinfAnimSpd = cast(cinf.animSpd, Float);
                var13 = (cinfAnimSpd < 0.0 ? -cinfAnimSpd : cinfAnimSpd);
            } else {
                var13 = 1.0;
            }
            if (!a.destroyed && a.stack.length > 0) {
                a.stack[a.stack.length - 1].speed = var13;
            }
            if (cinf.animSpd != null && cast(cinf.animSpd, Float) < 0.0) {
                a.reverse();
            }
        }
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
        {
        var owner2: en.Hero = this.owner;
        var var7: Float = cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var bumpSign: Int = (var7 > 0.0 ? 1 : -1);
            var var51: Float = 0.5 + (owner2.dx + owner2.bdx + (var7 < 0.0 ? -var7 : var7)) * 5.0;
            var var53: Float;
            if (owner2.get_pf() == null) {
                var53 = 0.0;
            } else {
                var pfX: Float = owner2.cx + owner2.xr;
                var var59: Int;
                if (bumpSign == -1) {
                    var59 = owner2.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner2.get_pf();
                    var59 = pf.left + pf.wid - 1 + 1;
                }
                var var66: Float;
                var66 = pfX - var59;
                var53 = (var66 < 0.0 ? -var66 : var66);
            }
            if (var51 < var53) {
                (cast owner2 : Entity).bump(var7, 0.0, true);
            }
        }
        }
        var anyHit: Bool = false;
        this.oneCrit = false;
        var owner3: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner3._team == null) {
            e = null;
        } else {
            var var71: tool.Team = owner3._team;
            e = var71.opponentsIterator.reset(var71);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            if (this.canHit(e1, null)) {
                this.hitFromWeapon(e1);
                anyHit = true;
            }
        }
        if (anyHit) {
            this.owner._level.fx.playWeaponFx(this.owner, super.get_curSkillInf().props.hitFx, 1.0, null, ((!this.oneCrit ? super.get_curSkillInf().props.color : null)), ((!this.oneCrit ? super.get_curSkillInf().props.color2 : null)));
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, Std.is(e, en.Mob) && !this.owner.isBehind(e) && (cast e : en.Mob).canBeBackStabbed());
        tool.atk.AttackUtils.hit(atk, e);
        this.oneCrit = this.oneCrit || atk.hasTag(2);
    }
}

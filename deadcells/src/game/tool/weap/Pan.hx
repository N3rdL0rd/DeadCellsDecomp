// This file has been completely decompiled.
package tool.weap;

import level.Platform;
import libs.heaps.slib.AnimManager;

class Pan extends tool.Weapon {
    public var oneCrit: Bool;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.oneCrit = false;
        super(o, i);
    }

    public override function dynOnFxFrame(cinf2: tool.Weapon.WeaponSkill, cinf: Data.Weapon_strikeChain): Void {
        if (!this.disableSounds && !this.customSoundManagement) {
            super.playReleaseSfx(null, null);
        }
        if (cinf.fxId != null) {
            this.owner._level.fx.playWeaponAnim(this.owner, super.get_curSkillInf(), super.get_curSkill().getCastSpeed(), null, super.get_curSkillInf().props.color, super.get_curSkillInf().props.color2);
        }
    }

    public override function dynOnAttackAnim(cinf2: tool.Weapon.WeaponSkill, cinf: Data.Weapon_strikeChain): Void {
        if (cinf.animId != null) {
            var a: AnimManager = this.owner.spr.get_anim().play(cinf.animId, null, null).stopOnLastFrame();
            var cinfAnimSpd2: Float;
            if (cinf.animSpd != null) {
                var cinfAnimSpd: Float;
                cinfAnimSpd = cast(cinf.animSpd, Float);
                cinfAnimSpd2 = (cinfAnimSpd < 0.0 ? -cinfAnimSpd : cinfAnimSpd);
            } else {
                cinfAnimSpd2 = 1.0;
            }
            if (!a.destroyed && a.stack.length > 0) {
                a.stack[a.stack.length - 1].speed = cinfAnimSpd2;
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
        var value: Float = cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var bumpSign: Int = (value > 0.0 ? 1 : -1);
            var value2: Float = 0.5 + (owner2.dx + owner2.bdx + (value < 0.0 ? -value : value)) * 5.0;
            var absDiff: Float;
            if (owner2.get_pf() == null) {
                absDiff = 0.0;
            } else {
                var pfX: Float = owner2.cx + owner2.xr;
                var left: Int;
                if (bumpSign == -1) {
                    left = owner2.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner2.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var diff: Float;
                diff = pfX - left;
                absDiff = (diff < 0.0 ? -diff : diff);
            }
            if (value2 < absDiff) {
                (cast owner2 : Entity).bump(value, 0.0, true);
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
            var team: tool.Team = owner3._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e2: Entity;
            e2 = e.next();
            if (this.canHit(e2, null)) {
                this.hitFromWeapon(e2);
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

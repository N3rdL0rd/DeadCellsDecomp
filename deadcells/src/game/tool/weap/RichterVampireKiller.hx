// This file has been completely decompiled.
package tool.weap;

import libs.heaps.slib.AnimManager;

class RichterVampireKiller extends tool.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        super.playReleaseSfx(null, null);
        var anyHit: Bool = false;
        var crouchArea: tool.Area = new tool.Area(super.get_curSkillInf().area.width * 24.0, super.get_curSkillInf().area.height * 0.75 * 24.0);
        crouchArea.setRelativePos(this.owner, crouchArea.widPx * 0.5, 0.0);
        if (crouchArea != null && ui.Console.ME.flags.exists("area")) {
            this.owner._level.fx.debugArea(crouchArea, 16755200);
        }
        var owner: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e2: Entity;
            e2 = e.next();
            if (super.canHit(e2, (this.owner.affects[0].length > 0 ? crouchArea : null))) {
                this.hitFromWeapon(e2);
                anyHit = true;
            }
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.addTag(7);
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess()) {
            e.bump(atk.dirSourceToTarget() * 0.1 * e.getDiminishingFactor(54, 3, 6, null), 0.0, null);
        }
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: Data.Weapon_strikeChain): Void {
        if (this.owner.affects[0].length > 0) {
            var a: AnimManager = this.owner.spr.get_anim().play(cinf.props.altAnim, null, null).stopOnLastFrame();
            var cinfAnimSpd2: Float;
            if (cinf.animSpd != null) {
                var cinfAnimSpd: Float;
                cinfAnimSpd = cast(cinf.animSpd, Float);
                cinfAnimSpd2 = (cinfAnimSpd < 0.0 ? -cinfAnimSpd : cinfAnimSpd);
            } else {
                cinfAnimSpd2 = 1.0;
            }
            var speed: Float = cinfAnimSpd2 * super.get_curSkill().getCastSpeed();
            if (!a.destroyed && a.stack.length > 0) {
                a.stack[a.stack.length - 1].speed = speed;
            }
        } else {
            super.dynOnAttackAnim(s, cinf);
        }
    }

    public override function dynOnFxFrame(s: tool.Weapon.WeaponSkill, cinf: Data.Weapon_strikeChain): Void {
        if (this.owner.affects[0].length > 0) {
            this.lastFx = this.owner._level.fx.playWeaponAnim(this.owner, cinf, super.get_curSkill().getCastSpeed(), cinf.props.hitFx, null, null);
        } else {
            this.lastFx = this.owner._level.fx.playWeaponAnim(this.owner, cinf, super.get_curSkill().getCastSpeed(), null, null, null);
        }
    }

    public override function tryToCancel(byWeapon: Bool): Bool {
        return false;
    }

    public override function allowTurnDuringCharge(): Bool {
        return false;
    }
}

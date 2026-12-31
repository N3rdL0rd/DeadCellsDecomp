// This file has been completely decompiled.
package tool.weap;

import level.Platform;
import libs.heaps.slib.AnimManager;

class DashSword extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        var dashing: Bool = cast(super.get_curSkillInf().props.threshold, Float) < 0.0;
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
        if (dashing) {
            this.owner.cancelVelocities();
            this.owner.bump(cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir, 0.0, null);
            this.owner.disableRepellingForS(1.0, true);
            var ownerCd: tool.Cooldown = this.owner.cd;
            var ownerCd2: tool.Cooldown = this.owner.cd;
            ownerCd._setF(1038090240, cast(super.get_curSkillInf().props.duration, Float) * ownerCd2.baseFps, false);
            this.owner.setAffectS(5, cast(super.get_curSkillInf().props.duration, Float));
        } else {
            var owner2: en.Hero = this.owner;
            var value: Float = cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir;
            if (owner2.life > 0 && !owner2.destroyed) {
                var n: Int;
                n = (value > 0.0 ? 1 : -1);
                var value2: Float;
                value2 = 0.5 + (owner2.dx + owner2.bdx + (value < 0.0 ? -value : value)) * 5.0;
                var value3: Float;
                if (owner2.get_pf() == null) {
                    value3 = 0.0;
                } else {
                    var value4: Float;
                    value4 = owner2.cx + owner2.xr;
                    var left: Int;
                    if (n == -1) {
                        left = owner2.get_pf().left;
                    } else {
                        var pf: Platform;
                        pf = owner2.get_pf();
                        left = pf.left + pf.wid - 1 + 1;
                    }
                    var value5: Float;
                    value5 = value4 - left;
                    value3 = (value5 < 0.0 ? -value5 : value5);
                }
                if (value2 < value3) {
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
            var e1: Entity;
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1, this._cycle);
                anyHit = true;
            }
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        var value: Float;
        var value2: Float;
        var value3: Float;
        var value4: Float;
        super.hitFromWeapon(e, _cycle);
        var dashing: Bool = cast(super.get_curSkillInf().props.threshold, Float) < 0.0;
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, super.get_cycle() != 0 && e.cd.fastCheck.exists(1537212416));
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess() && dashing) {
            var owner: en.Hero = this.owner;
            if (e == null) {
                value = 99999.0;
            } else {
                if (e == null) {
                    value2 = 99999.0;
                } else {
                    value3 = owner.cx + owner.xr - (e.cx + e.xr);
                    value4 = owner.cy + owner.yr - 0.020833333333333332 * owner.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    value2 = value3 * value3 + value4 * value4;
                }
                value = Math.sqrt(value2);
            }
            if (value >= super.get_curSkillInf().area.width * 0.5) {
                e.bump(-this.owner.dir * 0.2, -0.1, null);
            }
            var eCd: tool.Cooldown = e.cd;
            eCd._setF(1537212416, cast(this.itemInf.props.duration, Float) * e.cd.baseFps, false);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var flag: Bool;
        if (this.owner.cd.fastCheck.exists(1038090240)) {
            var anim: AnimManager = this.owner.spr.get_anim();
            var group: String = (!anim.destroyed && anim.stack.length > 0 ? anim.stack[0].group : null);
            flag = group == this.wInfos.strikeChain[0].animId;
        } else {
            flag = false;
        }
        if (flag) {
            this.owner.setAffectS(4, 0.1);
            tool.OnionSkin.fromEntity(this.owner, null, 12851455, cast 1, 0.3, false);
            this.owner._level.fx.tailLine(this.owner, 12851455, 0.6, 2.5, null);
        }
    }
}

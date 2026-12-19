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
            var var96: Float = cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir;
            if (owner2.life > 0 && !owner2.destroyed) {
                var var100: Int;
                var100 = (var96 > 0.0 ? 1 : -1);
                var var108: Float;
                var108 = 0.5 + (owner2.dx + owner2.bdx + (var96 < 0.0 ? -var96 : var96)) * 5.0;
                var var110: Float;
                if (owner2.get_pf() == null) {
                    var110 = 0.0;
                } else {
                    var var114: Float;
                    var114 = owner2.cx + owner2.xr;
                    var var116: Int;
                    if (var100 == -1) {
                        var116 = owner2.get_pf().left;
                    } else {
                        var pf: Platform;
                        pf = owner2.get_pf();
                        var116 = pf.left + pf.wid - 1 + 1;
                    }
                    var var123: Float;
                    var123 = var114 - var116;
                    var110 = (var123 < 0.0 ? -var123 : var123);
                }
                if (var108 < var110) {
                    owner2.bump(var96, 0.0, true);
                }
            }
        }
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner3._team == null) {
            e = null;
        } else {
            var var129: tool.Team = owner3._team;
            e = var129.opponentsIterator.reset(var129);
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
        var var41: Float;
        var var42: Float;
        var var49: Float;
        var var62: Float;
        super.hitFromWeapon(e, _cycle);
        var dashing: Bool = cast(super.get_curSkillInf().props.threshold, Float) < 0.0;
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, super.get_cycle() != 0 && e.cd.fastCheck.exists(1537212416));
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess() && dashing) {
            var owner2: en.Hero = this.owner;
            if (e == null) {
                var41 = 99999.0;
            } else {
                if (e == null) {
                    var42 = 99999.0;
                } else {
                    var49 = owner2.cx + owner2.xr - (e.cx + e.xr);
                    var62 = owner2.cy + owner2.yr - 0.020833333333333332 * owner2.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    var42 = var49 * var49 + var62 * var62;
                }
                var41 = Math.sqrt(var42);
            }
            if (var41 >= super.get_curSkillInf().area.width * 0.5) {
                e.bump(-this.owner.dir * 0.2, -0.1, null);
            }
            var eCd: tool.Cooldown = e.cd;
            eCd._setF(1537212416, cast(this.itemInf.props.duration, Float) * e.cd.baseFps, false);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var var9: Bool;
        if (this.owner.cd.fastCheck.exists(1038090240)) {
            var anim: AnimManager = this.owner.spr.get_anim();
            var var10: String;
            if (!anim.destroyed && anim.stack.length > 0) {
                var10 = anim.stack[0].group;
            } else {
                var10 = null;
            }
            var9 = var10 == this.wInfos.strikeChain[0].animId;
        } else {
            var9 = false;
        }
        if (var9) {
            this.owner.setAffectS(4, 0.1);
            tool.OnionSkin.fromEntity(this.owner, null, 12851455, cast 1, 0.3, false);
            this.owner._level.fx.tailLine(this.owner, 12851455, 0.6, 2.5, null);
        }
    }
}

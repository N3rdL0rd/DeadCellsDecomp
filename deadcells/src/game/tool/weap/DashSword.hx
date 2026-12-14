// This file has been completely decompiled.
package tool.weap;

import level.Platform;
import libs.heaps.slib.AnimManager;
class DashSword extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function onExecute(): Bool {
        var cdInst: tool.Cooldown.CdInst;
        var var100: Int;
        var var108: Float;
        var var110: Float;
        var var114: Float;
        var var116: Int;
        var pf: Platform;
        var var123: Float;
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        super.onExecute();
        var dashing: Bool = cast(super.get_curSkillInf().props.threshold, Float) < 0.0;
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
        if (dashing) {
            this.owner.cancelVelocities();
            this.owner.bump(cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir, 0.0, null);
            this.owner.disableRepellingForS(1.0, true);
            var ownerCd: tool.Cooldown = this.owner.cd;
            var ownerCd2: tool.Cooldown = this.owner.cd;
            var var66: Float = Math.ffloor(cast(super.get_curSkillInf().props.duration, Float) * ownerCd2.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(1038090240);
            if (get2 == null || var66 >= get2.frames || !false) {
                if (var66 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        ownerCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        ownerCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var66;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1038090240, var66);
                        ownerCd.fastCheck.set(1038090240, cdInst);
                        ownerCd.cdList.push(cdInst);
                    }
                }
            }
            this.owner.setAffectS(5, cast(super.get_curSkillInf().props.duration, Float), 0.0, null);
        } else {
            var owner2: en.Hero = this.owner;
            var var96: Float = cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir;
            if (owner2.life > 0 && !owner2.destroyed) {
                var100 = (var96 > 0.0 ? 1 : -1);
                var108 = 0.5 + (owner2.dx + owner2.bdx + (var96 < 0.0 ? -var96 : var96)) * 5.0;
                if (owner2.get_pf() == null) {
                    var110 = 0.0;
                } else {
                    var114 = owner2.cx + owner2.xr;
                    if (var100 == -1) {
                        var116 = owner2.get_pf().left;
                    } else {
                        pf = owner2.get_pf();
                        var116 = pf.left + pf.wid - 1 + 1;
                    }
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
        if (owner3._team == null) {
            e = null;
        } else {
            var var129: tool.Team = owner3._team;
            e = var129.opponentsIterator.reset(var129);
        }
        while (e.hasNext()) {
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
        var cdInst: tool.Cooldown.CdInst;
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
            var var86: Float = Math.ffloor(cast(this.itemInf.props.duration, Float) * e.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = eCd.fastCheck.get(1537212416);
            if (get2 == null || var86 >= get2.frames || !false) {
                if (var86 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        eCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        eCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var86;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1537212416, var86);
                        eCd.fastCheck.set(1537212416, cdInst);
                        eCd.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        var var10: String;
        var var9: Bool;
        super.fixedUpdate();
        if (this.owner.cd.fastCheck.exists(1038090240)) {
            var anim: AnimManager = this.owner.spr.get_anim();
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
            this.owner.setAffectS(4, 0.1, 0.0, null);
            tool.OnionSkin.fromEntity(this.owner, null, 12851455, cast 1, 0.3, false);
            this.owner._level.fx.tailLine(this.owner, 12851455, 0.6, 2.5, null);
        }
    }
}

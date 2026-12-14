// This file has been completely decompiled.
package tool.weap.bow;

import level.Platform;
class ExplosiveCrossBowOffHand extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function onExecute(): Bool {
        var var54: Float;
        var var58: Float;
        var var60: Int;
        var pf: Platform;
        var var67: Float;
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var e1Cd: tool.Cooldown;
        var var85: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var106: Float;
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.3);
        var owner2: en.Hero = this.owner;
        var var41: Float = 0.1 * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var var44: Int = (var41 > 0.0 ? 1 : -1);
            var var52: Float = 0.5 + (owner2.dx + owner2.bdx + (var41 < 0.0 ? -var41 : var41)) * 5.0;
            if (owner2.get_pf() == null) {
                var54 = 0.0;
            } else {
                var58 = owner2.cx + owner2.xr;
                if (var44 == -1) {
                    var60 = owner2.get_pf().left;
                } else {
                    pf = owner2.get_pf();
                    var60 = pf.left + pf.wid - 1 + 1;
                }
                var67 = var58 - var60;
                var54 = (var67 < 0.0 ? -var67 : var67);
            }
            if (var52 < var54) {
                owner2.bump(var41, 0.0, true);
            }
        }
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        if (owner3._team == null) {
            e = null;
        } else {
            var var72: tool.Team = owner3._team;
            e = var72.opponentsIterator.reset(var72);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (super.canHit(e1, null)) {
                var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                atk.addTag(2);
                tool.atk.AttackUtils.hit(atk, e1);
                if (atk.isSuccess()) {
                    e1Cd = e1.cd;
                    var85 = Math.ffloor(0.1 * e1.cd.baseFps * 1000.0) / 1000.0;
                    get2 = e1Cd.fastCheck.get(1528823808);
                    if (get2 == null || var85 >= get2.frames || !false) {
                        if (var85 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                e1Cd.cdList.remove(get2);
                                get2.frames = 0.0;
                                e1Cd.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var85;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(1528823808, var85);
                                e1Cd.fastCheck.set(1528823808, cdInst);
                                e1Cd.cdList.push(cdInst);
                            }
                        }
                    }
                    var106 = this.owner.dir * cast(super.get_curSkillInf().props.bump, Float);
                    e1.bump(var106, -0.15, null);
                    anyHit = true;
                }
            }
        }
        this.explode(this.owner.cx + this.owner.dir * 2, this.owner.cy);
        return anyHit;
    }

    public function explode(cx: Int, cy: Int): Void {
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var var37: Bool;
        var var124: Float;
        var var135: Float;
        var var145: Float;
        if (this.destroyed || super.get_curSkill() == null) {
            return;
        }
        var px: Float = 24.0 * (cx + 0.5);
        var py: Float = 24.0 * (cy + 0.9);
        this.owner._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/env/explode.wav", hxd.res.Sound) : hxd.res.Sound), px, py, 1.0, null, null);
        this.owner._level.fx.deflagration(px, py, 24.0 * cast(super.get_curSkillInf().props.range, Float), 16701503, 9717936);
        this.owner._level.viewport.shakeS(0.6, 0.2, 0.5);
        var owner2: en.Hero = this.owner;
        if (owner2._team == null) {
            e = null;
        } else {
            var var64: tool.Team = owner2._team;
            e = var64.opponentsIterator.reset(var64);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (e1.life > 0 && !e1.destroyed && e1.canBeHitBy(this.owner)) {
                var var75: Float = e1.cx + e1.xr;
                var var83: Float = e1.cy + e1.yr - 0.020833333333333332 * e1.hei;
                var var86: Float = cx + 0.5;
                var var88: Float = cy + 0.5;
                var37 = Math.sqrt((var75 - var86) * (var75 - var86) + (var83 - var88) * (var83 - var88)) <= cast(super.get_curSkillInf().props.range, Float);
            } else {
                var37 = false;
            }
            if (var37 && e1.sightCheckCase(cx, cy, false, null) && !e1.cd.fastCheck.exists(1528823808)) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                a.addTag(14);
                tool.atk.AttackUtils.hit(a, e1);
                if (Std.is(e1, en.Mob)) {
                    var124 = (px < (e1.cx + e1.xr) * 24.0 ? 1 : -1) * (0.4 + Math.random() * 0.19999999999999996) * cast(super.get_curSkillInf().props.bump, Float);
                    var135 = -(0.1 + Math.random() * 0.1) * cast(super.get_curSkillInf().props.bump, Float);
                    e1.bump(var124, var135, null);
                }
                if (a.isSuccess()) {
                    var145 = cast(super.get_curSkillInf().props.duration, Float) * e1.getDiminishingFactor(26, 1, 3, null);
                    e1.setAffectS(8, var145, 0.0, null);
                }
            }
        }
    }
}

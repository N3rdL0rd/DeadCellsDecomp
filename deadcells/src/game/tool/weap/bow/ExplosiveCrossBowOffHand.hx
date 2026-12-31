// This file has been completely decompiled.
package tool.weap.bow;

import level.Platform;

class ExplosiveCrossBowOffHand extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.3);
        var owner2: en.Hero = this.owner;
        var value: Float = 0.1 * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var n: Int = (value > 0.0 ? 1 : -1);
            var value2: Float = 0.5 + (owner2.dx + owner2.bdx + (value < 0.0 ? -value : value)) * 5.0;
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
                var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                atk.addTag(2);
                tool.atk.AttackUtils.hit(atk, e2);
                if (atk.isSuccess()) {
                    var e1Cd: tool.Cooldown;
                    e1Cd = e2.cd;
                    e1Cd._setF(1528823808, 0.1 * e2.cd.baseFps, false);
                    var value6: Float;
                    value6 = this.owner.dir * cast(super.get_curSkillInf().props.bump, Float);
                    e2.bump(value6, -0.15, null);
                    anyHit = true;
                }
            }
        }
        this.explode(this.owner.cx + this.owner.dir * 2, this.owner.cy);
        return anyHit;
    }

    public function explode(cx: Int, cy: Int): Void {
        if (this.destroyed || super.get_curSkill() == null) {
            return;
        }
        var px: Float = 24.0 * (cx + 0.5);
        var py: Float = 24.0 * (cy + 0.9);
        this.owner._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/explode.wav", hxd.res.Sound); }) : hxd.res.Sound), px, py, 1.0, null, null);
        this.owner._level.fx.deflagration(px, py, 24.0 * cast(super.get_curSkillInf().props.range, Float), 16701503, 9717936);
        this.owner._level.viewport.shakeS(0.6, 0.2, 0.5);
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
            var flag: Bool = e2.life > 0 && !e2.destroyed && e2.canBeHitBy(this.owner) && Math.sqrt(((e2.cx + e2.xr) - (cx + 0.5)) * ((e2.cx + e2.xr) - (cx + 0.5)) + ((e2.cy + e2.yr - 0.020833333333333332 * e2.hei) - (cy + 0.5)) * ((e2.cy + e2.yr - 0.020833333333333332 * e2.hei) - (cy + 0.5))) <= cast(super.get_curSkillInf().props.range, Float);
            if (flag && e2.sightCheckCase(cx, cy, false, null) && !e2.cd.fastCheck.exists(1528823808)) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                a.addTag(14);
                tool.atk.AttackUtils.hit(a, e2);
                if (Std.is(e2, en.Mob)) {
                    var value: Float;
                    value = (px < (e2.cx + e2.xr) * 24.0 ? 1 : -1) * (0.4 + Math.random() * 0.19999999999999996) * cast(super.get_curSkillInf().props.bump, Float);
                    var value2: Float;
                    value2 = -(0.1 + Math.random() * 0.1) * cast(super.get_curSkillInf().props.bump, Float);
                    e2.bump(value, value2, null);
                }
                if (a.isSuccess()) {
                    var value3: Float;
                    value3 = cast(super.get_curSkillInf().props.duration, Float) * e2.getDiminishingFactor(26, 1, 3, null);
                    e2.setAffectS(8, value3);
                }
            }
        }
    }
}

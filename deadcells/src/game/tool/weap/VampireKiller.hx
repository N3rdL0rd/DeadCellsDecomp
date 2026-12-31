// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.Platform;
import libs.misc.Bresenham;

class VampireKiller extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.owner.heroSignals.attackDealtSignal.add(this.onOwnerAttackDealt, null, null, null);
    }

    public override function dispose(): Void {
        super.dispose();
        this.owner.heroSignals.attackDealtSignal.remove(this.onOwnerAttackDealt);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        super.playReleaseSfx(null, null);
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.6);
        if (super.get_cycle() == 2) {
            this.owner._level.viewport.shakeS(0.5, 1.1, 0.2);
            var map: LevelMap = this.owner._level.map;
            var owner4: en.Hero = this.owner;
            var n: Int = Std.int((owner4.cx + owner4.xr) * 24.0 / 24.0 + this.owner.dir * 4);
            var owner5: en.Hero = this.owner;
            var n2: Int = Std.int((owner5.cy + owner5.yr) * 24.0 / 24.0);
            var outOfBounds: Bool = n < 0 || n >= map.wid || n2 < 0 || n2 >= map.hei || map.collisions[n + n2 * map.wid] & 1 != 0;
            if (outOfBounds) {
                var owner2: en.Hero;
                owner2 = this.owner;
                var owner3: en.Hero;
                owner3 = this.owner;
                this.owner._level.fx.stoneExplosion((owner2.cx + owner2.xr) * 24.0 + this.owner.dir * 4 * 24, (owner3.cy + owner3.yr) * 24.0, 24.0, 3355443, false, null);
            }
        }
        var owner6: en.Hero = this.owner;
        var value: Float = this.owner.dir * cast(super.get_curSkillInf().props.bump, Float);
        if (owner6.life > 0 && !owner6.destroyed) {
            var n3: Int = (value > 0.0 ? 1 : -1);
            var value2: Float = 0.5 + (owner6.dx + owner6.bdx + (value < 0.0 ? -value : value)) * 5.0;
            var value3: Float;
            if (owner6.get_pf() == null) {
                value3 = 0.0;
            } else {
                var value4: Float;
                value4 = owner6.cx + owner6.xr;
                var left: Int;
                if (n3 == -1) {
                    left = owner6.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner6.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var value5: Float;
                value5 = value4 - left;
                value3 = (value5 < 0.0 ? -value5 : value5);
            }
            if (value2 < value3) {
                (cast owner6 : Entity).bump(value, 0.0, true);
            }
        }
        this.owner.tryToPlayAtkSound();
        var anyHit: Bool = false;
        var owner7: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner7._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner7._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1, super.get_cycle());
                anyHit = true;
            }
        }
        return anyHit;
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: Rows.StrikeRow): Void {
        super.dynOnAttackAnim(s, cinf);
        if (super.get_cycle() == 2) {
            var owner: en.Hero = this.owner;
            var value: Float = this.owner.dir * 0.2;
            if (owner.life > 0 && !owner.destroyed) {
                var n: Int;
                n = (value > 0.0 ? 1 : -1);
                var value2: Float;
                value2 = 0.5 + (owner.dx + owner.bdx + (value < 0.0 ? -value : value)) * 5.0;
                var value3: Float;
                if (owner.get_pf() == null) {
                    value3 = 0.0;
                } else {
                    var value4: Float;
                    value4 = owner.cx + owner.xr;
                    var left: Int;
                    if (n == -1) {
                        left = owner.get_pf().left;
                    } else {
                        var pf: Platform;
                        pf = owner.get_pf();
                        left = pf.left + pf.wid - 1 + 1;
                    }
                    var value5: Float;
                    value5 = value4 - left;
                    value3 = (value5 < 0.0 ? -value5 : value5);
                }
                if (value2 < value3) {
                    (cast owner : Entity).bump(value, 0.0, true);
                }
            }
        }
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.addTag(7);
        atk.setTag(2, e.affects[88].length > 0);
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess()) {
            var value: Float = atk.dirSourceToTarget() * 0.1 * e.getDiminishingFactor(54, 3, 6, null);
            e.bump(value, 0.0, null);
        }
    }

    public function onOwnerAttackDealt(atk: tool.atk.AttackData, target: Entity): Void {
        if ((atk.sourceWeapon == this || atk.sourceItem == this.item) && Std.is(target, en.Mob) && target.life <= 0) {
            var au = this.owner._level.lAudio;
            var loader = hxd.Res.get_loader();
            au.playEvent((cast loader.loadCache("sfx/weapon/purpleDLC_vampireKiller_kill.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
            Bresenham.iterateDisc(target.cx, target.cy, Std.int(cast(this.itemInf.props.range, Float)), (this_, x) -> {
        this.owner._level.addAreaAffectS(this_, x, (0.8 + Math.random() * 0.19999999999999996) * cast(this.itemInf.props.aoeDuration, Float), 94, cast(this.itemInf.props.duration, Float), Const.scaleHeroValueToTier(this.itemInf.props.dps, atk.sourceTier), null);
        this.owner._level.addAreaAffectS(this_, x, (0.8 + Math.random() * 0.19999999999999996) * cast(this.itemInf.props.aoeDuration, Float), 88, cast(this.itemInf.props.duration, Float), Const.scaleHeroValueToTier(this.itemInf.props.dps, atk.sourceTier), null);
        return;
    });
        }
    }

    public override function dynOnFxFrame(s: tool.Weapon.WeaponSkill, cinf: Rows.StrikeRow): Void {
        if (cinf.fxId != null) {
            this.lastFx = this.owner._level.fx.playWeaponAnim(this.owner, cinf, super.get_curSkill().getCastSpeed(), null, null, null);
        }
    }
}

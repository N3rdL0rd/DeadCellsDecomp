// This file has been completely decompiled.
package tool.weap;

import level.Platform;
import libs.heaps.slib.AnimManager;

class Bible extends tool.Weapon {
    public var canThrow: Bool;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.canThrow = false;
        super(o, i);
        Assets.lib.get("atlas/bibleRigged.atlas");
    }

    public override function get_shootX(): Float {
        var shootX: Float = this.owner.get_shootX();
        var ownerDir: Int = this.owner.dir;
        var propsOffsetX: Float = cast(super.get_curSkillInf().props.offsetX, Float);
        return shootX + ownerDir * propsOffsetX;
    }

    public override function get_shootY(): Float {
        return this.owner.get_shootY() + cast(super.get_curSkillInf().props.offsetY, Float);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        super.playReleaseSfx(null, null);
        var bumpForce: Null<Float> = super.get_curSkillInf().props.bump;
        if (bumpForce != null) {
            var owner2: en.Hero = this.owner;
            var value: Float = cast(bumpForce, Float) * this.owner.dir;
            if (owner2.life > 0 && !owner2.destroyed) {
                var n: Int;
                n = (value > 0.0 ? 1 : -1);
                var value2: Float;
                value2 = 0.5 + (owner2.dx + owner2.bdx + (value < 0.0 ? -value : value)) * 5.0;
                var absDiff: Float;
                if (owner2.get_pf() == null) {
                    absDiff = 0.0;
                } else {
                    var ownerCellX: Float;
                    ownerCellX = owner2.cx + owner2.xr;
                    var left: Int;
                    if (n == -1) {
                        left = owner2.get_pf().left;
                    } else {
                        var pf: Platform;
                        pf = owner2.get_pf();
                        left = pf.left + pf.wid - 1 + 1;
                    }
                    var diff: Float;
                    diff = ownerCellX - left;
                    absDiff = (diff < 0.0 ? -diff : diff);
                }
                if (value2 < absDiff) {
                    (cast owner2 : Entity).bump(value, 0.0, true);
                }
            }
        }
        if (super.get_cycle() == 0) {
            this.owner._level.fx.bibleFlyingPage(this.owner._level.fx.bgNormalSb, this.get_shootX(), this.get_shootY(), this.owner.dir * 0.5, -0.5 + Math.random() * 0.7);
            this.owner._level.fx.bibleFlyingPage(this.owner._level.fx.bgNormalSb, this.get_shootX(), this.get_shootY(), this.owner.dir * 0.5, -0.5 + Math.random() * 0.7);
            this.owner._level.fx.bibleFlyingPage(this.owner._level.fx.bgNormalSb, this.get_shootX(), this.get_shootY(), this.owner.dir * 0.5, -0.5 + Math.random() * 0.7);
            this.owner._level.fx.bibleFlyingPage(this.owner._level.fx.bgNormalSb, this.get_shootX(), this.get_shootY(), this.owner.dir * 0.5, -0.5 + Math.random() * 0.7);
            this.owner._level.viewport.bumpDir(this.owner.dir, 0.9);
        } else {
            if (super.get_cycle() == 1) {
                this.canThrow = false;
                this.owner._level.fx.bibleFlyingPage(this.owner._level.fx.bgNormalSb, this.get_shootX(), this.get_shootY(), this.owner.dir * 0.5, -0.5 + Math.random() * 0.6);
                this.owner._level.fx.bibleFlyingPage(this.owner._level.fx.bgNormalSb, this.get_shootX(), this.get_shootY(), this.owner.dir * 0.5, -0.5 + Math.random() * 0.6);
                this.owner._level.fx.bibleFlyingPage(this.owner._level.fx.bgNormalSb, this.get_shootX(), this.get_shootY(), this.owner.dir * 0.5, -0.5 + Math.random() * 0.6);
                this.owner._level.fx.bibleFlyingPage(this.owner._level.fx.bgNormalSb, this.get_shootX(), this.get_shootY(), this.owner.dir * 0.5, -0.5 + Math.random() * 0.6);
                this.owner._level.viewport.shakeS(0.6, 1.3, 0.25);
            } else {
                if (super.get_cycle() == 2) {
                    this.throwBible(null);
                    if (this.item.hasAffix("DoubleBullets")) {
                        this.throwBible(1.5 * Math.PI);
                    }
                    var a: AnimManager;
                    a = this.owner.spr.get_anim().play(super.get_curSkillInf().props.altAnim, null, null);
                }
            }
        }
        var anyHit: Bool = false;
        this.owner.tryToPlayAtkSound();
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
                this.hitFromWeapon(e2, super.get_cycle());
                anyHit = true;
                if (super.get_cycle() == 1 && (Std.is(e2, en.Mob) && !(cast e2 : en.Mob).isTrashMob() || Std.is(e2, en.inter.Door))) {
                    this.canThrow = true;
                }
            }
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        tool.atk.AttackUtils.hit(atk, e);
    }

    public override function incrementCycle(): Void {
        if (super.isLastCycle() || (super.get_cycle() == 1 && !this.canThrow)) {
            super.set_cycle(0);
        } else {
            var weapon = this;
            weapon.set_cycle(weapon.get_cycle() + 1);
        }
    }

    public function throwBible(ang: Null<Float>): Void {
        if (ang == null) {
            ang = Math.PI / 2.0;
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, true);
        atk.setTag(14, true);
        atk.setTag(7, true);
        atk.setTag(5, true);
        atk.setTag(4, true);
        atk.setTag(15, true);
        atk.setTag(28, true);
        var b: en.bu.BibleBullet = new en.bu.BibleBullet(this.owner, atk, cast(ang, Float), this.owner.dir);
        b.init();
        b.initOrigin(this.get_shootX(), this.get_shootY());
        b.pierceCount += 99999;
        b.maxDist = 2399976.0;
        b.ignoreWalls = true;
    }

    public override function dynOnFxFrame(s: tool.Weapon.WeaponSkill, cinf: Data.Weapon_strikeChain): Void {
        if (cinf.fxId != null) {
            this.lastFx = this.owner._level.fx.playWeaponAnim(this.owner, cinf, super.get_curSkill().getCastSpeed(), null, null, null);
        }
    }
}

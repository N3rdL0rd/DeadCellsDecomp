// This file has been completely decompiled.
package tool.weap.bow;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.HSprite;
import level.Platform;

class ExplosiveCrossBow extends tool.weap.BaseBow {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function get_shootY(): Float {
        var owner: en.Hero = this.owner;
        return (owner.cy + owner.yr) * 24.0 - (this.owner.affects[0].length > 0 ? 24.0 : 37.599999999999994);
    }

    public override function get_shootX(): Float {
        return this.owner.get_shootX() + (this.owner.affects[0].length > 0 ? 4 : 0);
    }

    public override function onBowCharging(r: Float): Void {
        super.onBowCharging(r);
        this.owner._level.fx.chargeCircleToDot(this.get_shootX() + this.owner.dir * 30, this.get_shootY(), 20.0, r, 14768158, null);
    }

    public function explode(b: en.Bullet, te: Entity): Void {
        if (this.destroyed || super.get_curSkill() == null) {
            return;
        }
        super.playHitSfx(null, null);
        this.owner._level.fx.deflagration((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, 24.0 * cast(this.get_curSkillInf().props.range, Float), 16701503, 9717936);
        this.owner._level.viewport.shakeS(0.6, 0.2, 0.5);
        var a: tool.atk.AttackData;
        if (te != null) {
            a = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
            a.carrier = b;
            a.addTag(2);
            tool.atk.AttackUtils.hit(a, te);
            if (Std.is(te, en.Mob)) {
                te.bump((((te == null ? b.dir : ((te.cx + te.xr) * 24.0 < (b.cx + b.xr) * 24.0 ? -1 : 1))) * (0.4 + (Math.random() * 0.19999999999999996)) * cast(this.get_curSkillInf().props.bump, Float)), -(0.1 + Math.random() * 0.1) * (cast(this.get_curSkillInf().props.bump, Float)), null);
            }
            if (a.isSuccess()) {
                te.setAffectS(8, cast(this.get_curSkillInf().props.duration, Float) * te.getDiminishingFactor(26, 1, 2, null));
            }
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
            var e: Entity = e.next();
            var flag: Bool;
            if (e != te && e.life > 0 && !e.destroyed && e.canBeHitBy(this.owner)) {
                var dist: Float;
                if (e == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (e == null) {
                        distSq = 99999.0;
                    } else {
                        var heiScale: Float = 0.020833333333333332;
                        var dx: Float = (b.cx + b.xr) - (e.cx + e.xr);
                        var dy: Float = ((b.cy + b.yr) - heiScale * b.hei) - ((e.cy + e.yr) - heiScale * e.hei);
                        distSq = dx * dx + dy * dy;
                    }
                    dist = Math.sqrt(distSq);
                }
                var curSkillInf: Data.Weapon_strikeChain = this.get_curSkillInf();
                flag = dist <= cast(curSkillInf.props.range, Float);
            } else {
                flag = false;
            }
            var flag2: Bool;
            if (flag) {
                var sightSelf: en.Bullet = b;
                flag2 = sightSelf.sightCheck(e);
            } else {
                flag2 = false;
            }
            if (flag2) {
                a = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                a.carrier = b;
                var curSkillInf2: Data.Weapon_strikeChain = this.get_curSkillInf();
                a.overrideBaseDamage(curSkillInf2.props.power2);
                tool.atk.AttackUtils.hit(a, e);
                if (Std.is(e, en.Mob)) {
                    e.bump((e == null ? b.dir : ((b.cx + b.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1)) * (0.4 + Math.random() * 0.19999999999999996) * cast(this.get_curSkillInf().props.bump, Float), -(0.1 + Math.random() * 0.1) * cast(this.get_curSkillInf().props.bump, Float), null);
                }
                if (a.isSuccess()) {
                                        e.setAffectS(8, cast(this.get_curSkillInf().props.duration2, Float) * e.getDiminishingFactor(26, 1, 3, null));
                }
            }
        }
    }

    public override function shoot(bulletsOut: Array<en.Bullet>): Void {
        super.shoot(bulletsOut);
        var ang: Float = super.getBowTargetAng(cast Const.value0("ShootRange"), null, false);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.overrideBaseDamage(0);
        var b: en.Bullet = en.Bullet.shoot(this.owner, atk, ang, 1, "smallArrow");
        b.enableHeroFalling(null);
        b.shootFromWeapon(this);
        b.maxDist = (cast Const.value0("ShootRange")) * 24.0;
        b.tail = en.BulletTail.Line(cast(super.get_curSkillInf().glowColor, Int), 0.7, null);
        var bSpr: HSprite = b.spr;
        bSpr.set(null, "explosiveArrow");
        b.ammoSkin = "brokenExplosiveArrow";
        var glowColor: Int = cast(super.get_curSkillInf().glowColor, Int);
        var value2: Null<Float> = cast 2;
        if (value2 == null) {
            value2 = 1.0;
        }
        b.removeAllLights(true);
        var rand: Float = 0.9 + Math.random() * 0.20000000000000007;
        b.createLight(glowColor, 1.2 * cast(value2, Float), 5.0 * rand, 0.35);
        b.onBulletHit = (e2, a) -> {
            if (!e2.dontStopBullets) {
                this.explode(b, e2);
            }
            return;
        };
        b.onBlock = (byEnt: Bool) -> {
            explode(b, null);
        };
        if (bulletsOut != null) {
            bulletsOut.push(b);
        }
        this.owner._level.fx.shoot(this.get_shootX(), this.get_shootY(), ang, b.getTailColor());
        FlashLight.create(this.owner._level, this.get_shootX() + this.owner.dir * 30, this.get_shootY(), 33023, 48.0, 0.8, null, null);
    }
}

class ExplosiveCrossBowOffHand extends tool.Weapon {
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
            var absDiff: Float;
            if (owner2.get_pf() == null) {
                absDiff = 0.0;
            } else {
                var ownerCellX: Float = owner2.cx + owner2.xr;
                var left: Int;
                if (n == -1) {
                    left = owner2.get_pf().left;
                } else {
                    var pf: Platform = owner2.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var diff: Float = ownerCellX - left;
                absDiff = (diff < 0.0 ? -diff : diff);
            }
            if (value2 < absDiff) {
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
            var e2: Entity = e.next();
            if (super.canHit(e2, null)) {
                var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                atk.addTag(2);
                tool.atk.AttackUtils.hit(atk, e2);
                if (atk.isSuccess()) {
                    var e1Cd: tool.Cooldown = e2.cd;
                    e1Cd.setF("explosiveXboxMeleeHit", 0.1 * e2.cd.baseFps, false);
                    var value6: Float = this.owner.dir * cast(super.get_curSkillInf().props.bump, Float);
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
        this.owner._level.lAudio.playEventAt(hxd.Res.sfx.env.explode, px, py, 1.0, null, null);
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
            var e2: Entity = e.next();
            var eAlive: Bool = e2.life > 0 && !e2.destroyed && e2.canBeHitBy(this.owner) && Math.sqrt(((e2.cx + e2.xr) - (cx + 0.5)) * ((e2.cx + e2.xr) - (cx + 0.5)) + ((e2.cy + e2.yr - 0.020833333333333332 * e2.hei) - (cy + 0.5)) * ((e2.cy + e2.yr - 0.020833333333333332 * e2.hei) - (cy + 0.5))) <= cast(super.get_curSkillInf().props.range, Float);
            if (eAlive && e2.sightCheckCase(cx, cy, false, null) && !e2.cd.has("explosiveXboxMeleeHit")) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                a.addTag(14);
                tool.atk.AttackUtils.hit(a, e2);
                if (Std.is(e2, en.Mob)) {
                    var rand: Float = (px < (e2.cx + e2.xr) * 24.0 ? 1 : -1) * (0.4 + Math.random() * 0.19999999999999996) * cast(super.get_curSkillInf().props.bump, Float);
                    var rand2: Float = -(0.1 + Math.random() * 0.1) * cast(super.get_curSkillInf().props.bump, Float);
                    e2.bump(rand, rand2, null);
                }
                if (a.isSuccess()) {
                    var sec: Float = cast(super.get_curSkillInf().props.duration, Float) * e2.getDiminishingFactor(26, 1, 3, null);
                    e2.setAffectS(8, sec);
                }
            }
        }
    }
}

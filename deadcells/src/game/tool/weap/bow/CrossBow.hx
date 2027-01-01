// This file has been completely decompiled.
package tool.weap.bow;

import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;

class CrossBow extends tool.weap.BaseBow {
    public var angs: Array<Float>;
    public var hookSent: Bool;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.angs = [0.0, -0.19634954084936207, 0.19634954084936207, -0.5497787143782138, 0.5497787143782138];
        super(o, i);
    }

    public override function get_shootY(): Float {
        var owner: en.Hero = this.owner;
        return (owner.cy + owner.yr) * 24.0 - (this.owner.affects[0].length > 0 ? 24.0 : 33.599999999999994);
    }

    public override function onBowChargeStart(): Void {
        super.onBowChargeStart();
        this.hookSent = false;
    }

    public override function onBowCharging(r: Float): Void {
        super.onBowCharging(r);
        var propsPct: Float = cast(super.get_curSkillInf().props.pct, Float);
        if (r >= propsPct && !this.hookSent) {
            this.hookSent = true;
            var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
            atk.overrideBaseDamage(1);
            atk.addTag(12);
            var owner: Entity = this.owner;
            var ang: Float = (this.owner.dir == 1 ? 0.0 : 3.14);
            var speed: Null<Float> = super.get_curSkillInf().props.speed;
            if (speed == null) {
                speed = 1.0;
            }
            var b: en.Bullet = new en.Bullet(owner, atk, ang, speed, "smallArrow");
            b.init();
            b.shootFromWeapon(this);
            b.pierceCount += -99;
            b.hasGravity = false;
            b.maxDist = cast(super.get_curSkillInf().props.range, Float) * 24.0;
            b.tail = en.BulletTail.Custom("fxChain", 3247327, 0.8, 0.4);
            b.removeAmmoDrop();
            var bSpr: HSprite = b.spr;
                        bSpr.set(null, "kunai");
            b.ignoreTrashMobs = true;
            b.onBulletHit = function(e: Entity, a: tool.atk.AttackData) {
        var dist3: Float;
        var distSq: Float;
        var dx: Float;
        var arg0OwnerCenterY: Float;
        var dir: Int;
        var value6: Float;
        var distSq2: Float;
        var dx2: Float;
        var arg0OwnerCenterY2: Float;
        var dir2: Int;
        var dist: Float;
        var dist2: Float;
        if (a == null || !a.isSuccess() || e.life <= 0 || e.destroyed) {
            return;
        }
        var arg0Owner: en.Hero = this.owner;
        if (e == null) {
            dist3 = 99999.0;
        } else {
            if (e == null) {
                distSq = 99999.0;
            } else {
                dx = arg0Owner.cx + arg0Owner.xr - (e.cx + e.xr);
                arg0OwnerCenterY = arg0Owner.cy + arg0Owner.yr - 0.020833333333333332 * arg0Owner.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                distSq = dx * dx + arg0OwnerCenterY * arg0OwnerCenterY;
            }
            dist3 = Math.sqrt(distSq);
        }
        if (dist3 >= 3.0) {
            var arg0Owner2: en.Hero = this.owner;
            dir = (arg0Owner2 == null ? e.dir : ((arg0Owner2.cx + arg0Owner2.xr) * 24.0 < (e.cx + e.xr) * 24.0 ? -1 : 1));
            var propsBump: Float = cast(this.get_curSkillInf().props.bump, Float);
            var value12: Float = dir * propsBump;
            var arg0Owner5: en.Hero = this.owner;
            if (e == null) {
                value6 = 99999.0;
            } else {
                if (e == null) {
                    distSq2 = 99999.0;
                } else {
                    dx2 = arg0Owner5.cx + arg0Owner5.xr - (e.cx + e.xr);
                    arg0OwnerCenterY2 = arg0Owner5.cy + arg0Owner5.yr - 0.020833333333333332 * arg0Owner5.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    distSq2 = dx2 * dx2 + arg0OwnerCenterY2 * arg0OwnerCenterY2;
                }
                value6 = Math.sqrt(distSq2);
            }
            var value13: Float = value12 * value6 / cast(this.get_curSkillInf().props.range, Float);
            e.bump(value13, 0.0, null);
        }
        var sec: Float = cast(this.get_curSkillInf().props.duration, Float) * (0.2 + 0.8 * e.getDiminishingFactor(24, 5, 15, null));
        e.setAffectS(9, sec);
        var sec2: Float = cast(this.get_curSkillInf().props.duration, Float) * e.getDiminishingFactor(25, 1, 5, null);
        e.setAffectS(15, sec2);
        e.disableRepellingForS(this.get_curSkillInf().charge, true);
        this.owner._level.fx.hookGrab(e, 3247327);
        var fx2: Fx = this.owner._level.fx;
        var shootX: Float = this.get_shootX();
        var arg0Owner6: en.Hero = this.owner;
        dir2 = (e == null ? arg0Owner6.dir : ((e.cx + e.xr) * 24.0 < (arg0Owner6.cx + arg0Owner6.xr) * 24.0 ? -1 : 1));
        var arg0Owner3: en.Hero = this.owner;
        if (e == null) {
            dist = 99999.0;
        } else {
            var arg0OwnerX: Float = (arg0Owner3.cx + arg0Owner3.xr) * 24.0;
            var arg0OwnerCenterY: Float = (arg0Owner3.cy + arg0Owner3.yr) * 24.0 - arg0Owner3.hei * 0.5;
            var eX: Float = (e.cx + e.xr) * 24.0;
            var eCenterY: Float = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
            dist = Math.sqrt((arg0OwnerX - eX) * (arg0OwnerX - eX) + (arg0OwnerCenterY - eCenterY) * (arg0OwnerCenterY - eCenterY));
        }
        var shootY: Float = this.get_shootY();
        var arg0Owner4: en.Hero = this.owner;
        if (e == null) {
            dist2 = 99999.0;
        } else {
            var arg0OwnerX: Float = (arg0Owner4.cx + arg0Owner4.xr) * 24.0;
            var arg0OwnerCenterY: Float = (arg0Owner4.cy + arg0Owner4.yr) * 24.0 - arg0Owner4.hei * 0.5;
            var eX: Float = (e.cx + e.xr) * 24.0;
            var eCenterY: Float = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
            dist2 = Math.sqrt((arg0OwnerX - eX) * (arg0OwnerX - eX) + (arg0OwnerCenterY - eCenterY) * (arg0OwnerCenterY - eCenterY));
        }
        fx2.lockChain(shootX + dir2 * dist * 0.5, shootY, dist2, (this.owner.dir == 1 ? 0.0 : 3.14), 3247327, null);
    };
        }
    }

    public override function shoot(bulletsOut: Array<en.Bullet>): Void {
        this.owner._level.viewport.bumpDir(-this.owner.dir, cast 1);
        var n: Int = this.angs.length;
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var power: Dynamic = super.get_curSkillInf().power;
        var rand: libs.Rand = null;
        var flag: Bool = false;
        var initialDmg: Float;
        if (power == null) {
            initialDmg = 0.0;
        } else {
            switch (Type.typeof(power)) {
                case TInt, TFloat:
                    initialDmg = cast(power, Float);
                case TBool:
                    initialDmg = (cast(power, Bool) == true ? 1.0 : 0.0);
                case TClass(var22):
                    if (var22 != hl.types.ArrayBase) {
                        if (var22 != String) {
                            initialDmg = 0.0;
                        } else {
                            initialDmg = cast(Std.parseInt("0x" + ((power == null ? null : Std.string(power))).substr(1, 999)), Int);
                        }
                    } else {
                        var power3: Array<Float>;
                        power3 = power;
                        if (power3.length == 1) {
                            if (flag || Cdb.NO_RANDOM) {
                                initialDmg = power3[0];
                            } else {
                                var base: Float = power3[0];
                                var value: Float;
                                if (rand == null) {
                                    value = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    value = 0.9 + rand.rand() * 0.20000000000000007;
                                }
                                var value2: Float;
                                value2 = base * value;
                                initialDmg = ((Type.typeof(power3[0]) == Type.ValueType.TInt ? Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) : value2));
                            }
                        } else {
                            if (flag) {
                                initialDmg = (power3[0] + power3[1]) * 0.5;
                            } else {
                                if (rand == null) {
                                    var power4: Float;
                                    power4 = power3[0];
                                    var power5: Float = power3[1];
                                    initialDmg = power4 + Math.random() * (power5 - power4);
                                } else {
                                    var power6: Float;
                                    power6 = power3[0];
                                    initialDmg = power6 + rand.rand() * (power3[1] - power6);
                                }
                            }
                        }
                    }
                default:
                    initialDmg = 0.0;
            }
        }
        atk.overrideBaseDamage(initialDmg / n);
        atk.setTag(2, this.owner.cd.has("crossBowCrit"));
        this.owner.cd.unset("crossBowCrit");
        super.stopCritFeedback();
        var i: Int = 0;
        var volleyDmg: haxe.ds.ObjectMap<Dynamic,Null<Int>> = new haxe.ds.ObjectMap<Dynamic,Null<Int>>();
        while (i < n) {
            if (!super.consumeAmmo()) {
                break;
            }
            var ang: Float = (this.owner.dir == 1 ? this.angs[i] : 3.14 - this.angs[i]);
            var spd: Null<Float> = 1.2;
            if (spd == null) {
                spd = 1.0;
            }
            var b: en.Bullet = new en.Bullet(this.owner, atk, ang, spd, "smallArrow");
            b.init();
            b.shootFromWeapon(this);
            b.maxDist = (cast 11) * 0.8 * 24.0;
            b.tail = en.BulletTail.Line(16744448, 0.3, null);
            var bSpr: HSprite = b.spr;
            var rtLib:SpriteLib = null;
            var rtRandom = Std.random;
            var lib: SpriteLib = bSpr.lib;
            var rtFrame = 0;
            if (rtFrame < 0 || !lib.groups.exists("smallBolt") || (lib.groups.get("smallBolt") : LibGroup).frames.length <= rtFrame) {
                throw "Unknown group " + "smallBolt";
            }
                        bSpr.set(rtLib, "smallBolt", (((rtRandom == null ? Std.random : rtRandom))(lib.groups.get("smallBolt").frames.length)));
            var value4: Null<Float> = cast 2;
            if (value4 == null) {
                value4 = 1.0;
            }
            b.removeAllLights(true);
            b.createLight(16719904, 1.2 * cast(value4, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
            b.hitLightIntensity = 1.0 / n;
            this.owner._level.fx.shoot(super.get_shootX(), this.get_shootY(), ang, b.getTailColor());
            b.beforeHit = function(e: Entity, atk: tool.atk.AttackData) {
        if (volleyDmg.exists(e)) {
            atk.volleyDmg = cast(volleyDmg.get(e), Int);
        }
    };
            b.onBulletHit = function(e: Entity, atk: tool.atk.AttackData) {
        var toSet: Int;
        if (!atk.isSuccess()) {
            return;
        }
        if (volleyDmg.exists(e)) {
            toSet = cast(volleyDmg.get(e), Int) + atk.inflictedDmg;
        } else {
            toSet = atk.inflictedDmg;
        }
        volleyDmg.set(e, toSet);
    };
            if (bulletsOut != null) {
                bulletsOut.push(b);
            }
            i++;
        }
        FlashLight.create(this.owner._level, super.get_shootX(), this.get_shootY(), (atk.hasTag(2) ? 16755200 : 33023), 48.0, 0.8, null, null);
    }
}

class CrossBowOffHand extends tool.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function playReleaseSfx(volume: Null<Float>, holdCond: (Void -> Bool), loop: Bool = false, fadeOutTime: Null<Float> = null, pitch: Null<Float> = null): Void {
        if (!this.owner.cd.has("crossBowCrit")) {
            super.customPlaySfx("Release", null, volume, holdCond, loop, fadeOutTime, pitch);
        }
    }

    public override function onExecute(): Bool {
        var hasSetF: Bool;
        super.onExecute();
        var crossBowWeapon: tool.Weapon = null;
        for (weapon in this.owner.weaponsManager.mainWeapons) {
            if (weapon.wInfos.item == "CrossBow") {
                crossBowWeapon = weapon;
                break;
            }
        }
        if (crossBowWeapon != null) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            hasSetF = ownerCd.hasSetF("crossBowCrit", 99999.0 * this.owner.cd.baseFps, false);
            if (!hasSetF) {
                crossBowWeapon.setCritFeedback(null);
            }
            for (ammo in (cast this.owner._level.entitiesByClass.get(60619) : Array<en.loot.Ammo>)) {
                if (ammo.item == crossBowWeapon.item) {
                    ammo.fallFromEntity(true);
                }
            }
            crossBowWeapon.item.refillAmmo();
        }
        return false;
    }
}

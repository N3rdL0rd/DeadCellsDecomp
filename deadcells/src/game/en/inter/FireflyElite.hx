// This file has been completely decompiled.
package en.inter;

import tool.skill.OldSkill;
import libs.heaps.ImageExtender;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;

class FireflyElite extends en.Interactive {
    public static function getFromOwner(e: Entity): en.inter.FireflyElite {
        if (e.life <= 0 || e.destroyed) {
            return null;
        }
        var fireflyElites: Array<en.inter.FireflyElite> = e._level.getEntities(en.inter.FireflyElite);
        for (se in fireflyElites) {
            if (se.life > 0 && !se.destroyed && se.parent == e) {
                return se;
            }
        }
        return null;
    }

    public static var __eclids: Array<Int> = [776, 47977, 38538];

    @:s public var color: Int = 2415519;
    @:s public var tx: Float;
    @:s public var ty: Float;
    @:s public var skillInf: CdbRow<Data.Mob_skill>;
    @:s public var parentMob: en.Mob;
    public var shoot: OldSkill;
    @:s public var canShoot: Bool = true;
    @:s public var shootAng: Float = 0.0;
    @:s public var shootCount: Int = 0;

    public function new(lvl: pr.Level, x: Int, y: Int, m: en.Mob, inf: Data.Mob_skill) {
        super(lvl, x, y);
        this.skillInf = inf;
        this.parent = m;
        this.xr = 0.5;
        this.hei = 24.0;
        this.radius = this.hei * 0.5;
        this.frict = cast(this.skillInf.props.frict, Float);
        this.onScreenPadding = 200;
        super.disableAllPhysics();
        this.parentMob = m;
        super.set_team(this._level.teamMob);
        this.tx = (this.cx + this.xr) * 24.0;
        this.ty = (this.cy + this.yr) * 24.0;
        this.isAlwaysUpdated = true;
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var dpForeground: Int = Const.DP_FOREGROUND;
        super.initSprite(assetsGameElements, "shard", 0.5, 0.5, dpForeground, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.gameElements_n));
        super.set_easeSpritePos(true);
    }

    public override function init(): Void {
        super.init();
        this.shoot = new OldSkill("shoot", this, null);
        this.shoot.setTimers(this.skillInf.charge, this.skillInf.coolDown, null);
        this.shoot.dynOnChargeStart = function() {
        var shootAng: Float;
        this.cancelVelocities();
        var parentMobATarget: Entity = this.parentMob.aTarget;
        if (parentMobATarget == null) {
            shootAng = 0.0;
        } else {
            shootAng = Math.atan2((parentMobATarget.cy + parentMobATarget.yr) * 24.0 - parentMobATarget.hei * 0.5 - this.get_shootY(), (parentMobATarget.cx + parentMobATarget.xr) * 24.0 - this.get_shootX());
        }
        this.shootAng = shootAng;
        var t: Float = this.skillInf.charge;
        this._level.fx.chargeStarFree(this.get_shootX(), this.get_shootY(), t, 15176728);
        this._level.fx.linePreviewFaded(this.get_shootX(), this.get_shootY(), this.shootAng, (cast Const.value0("ShootRange")) * 24.0, t, 15418388, null);
    };
        this.shoot.dynOnExecute = function(_arg: Float) {
        this.shootCount = cast(this.skillInf.props.count, Int);
        this.canShoot = true;
    };
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.y -= this.hei * 0.5;
        var spr3: HSprite = this.spr;
        var x: Float = spr3.x + Math.cos(pr.Game.ME.ftime * 0.031) * 2.0;
        spr3.x = x;
        var spr4: HSprite = this.spr;
        var y: Float = spr4.y + Math.sin(pr.Game.ME.ftime * 0.041) * 2.0;
        spr4.y = y;
        if (!this.cd.hasSetS("shieldFx", 0.03, false)) {
            var fx2: Fx = this._level.fx;
            fx2.subTeleporter(((this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0)), ((this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0)), this.color);
        }
    }

    public override function fixedUpdate(): Void {
        var dist: Float;
        var distSq: Float;
        var a: Float;
        var value3: Float;
        var distSq2: Float;
        super.fixedUpdate();
        this._level.fx.markerFreeDot(this.get_shootX(), this.get_shootY(), 2415519, 0.06);
        var parent: Entity = this.parent;
        if (!(parent.life > 0 && !parent.destroyed && this.parentMob.aTarget != null)) {
            super.destroy();
            return;
        } else {
            var parentMob2: en.Mob = this.parentMob;
            var parentMobATarget3: Entity = this.parentMob.aTarget;
            if (parentMobATarget3 == null) {
                dist = 99999.0;
            } else {
                if (parentMobATarget3 == null) {
                    distSq = 99999.0;
                } else {
                    var dx: Float = parentMob2.cx + parentMob2.xr - (parentMobATarget3.cx + parentMobATarget3.xr);
                    var roundtripScale:Float = 0.020833333333333332;
                    var parentMobCenterY: Float = parentMob2.cy + parentMob2.yr - roundtripScale * parentMob2.hei - (parentMobATarget3.cy + parentMobATarget3.yr - roundtripScale * parentMobATarget3.hei);
                    distSq = dx * dx + parentMobCenterY * parentMobCenterY;
                }
                dist = Math.sqrt(distSq);
            }
        }
        var ownerAtRange: Bool = dist <= cast(this.skillInf.props.range, Int);
        if (!ownerAtRange) {
            this.shootCount = 0;
        }
        if (this.shootCount > 0 && !this.cd.hasSetF("shootTick", cast(this.skillInf.props.tick, Float) * this.cd.baseFps, false)) {
            this._level.fx.shootFromAir(this.get_shootX(), this.get_shootY(), 15418388);
            var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, this.skillInf.power, null);
            var b: en.bu.MagicMissile = new en.bu.MagicMissile(this, atk, this.shootAng, 0.7, 15418388, true);
            b.init();
            b.setDepth(Const.DP_FOREGROUND);
            b.maxDist = (cast Const.value0("ShootRange")) * 1.5 * 24.0;
            b.onScreenPadding = 150;
            b.ignoreWalls = true;
            this.shootCount--;
            if (this.parentMob != null && this.parentMob.aTarget != null) {
                this.shootAng += {
                                var parentMobATarget4: Entity = this.parentMob.aTarget;
                var ang: Float = (parentMobATarget4 == null ? 0.0 : Math.atan2((parentMobATarget4.cy + parentMobATarget4.yr) * 24.0 - parentMobATarget4.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (parentMobATarget4.cx + parentMobATarget4.xr) * 24.0 - (this.cx + this.xr) * 24.0));
                var shootAng: Float = this.shootAng;
                var ang2: Float = ang;
                while (ang2 < -3.141592653589793) {
                    ang2 += 6.283185307179586;
                }
                while (ang2 > 3.141592653589793) {
                    ang2 -= 6.283185307179586;
                }
                var shootAng2: Float = shootAng;
                while (shootAng2 < -3.141592653589793) {
                    shootAng2 += 6.283185307179586;
                }
                while (shootAng2 > 3.141592653589793) {
                    shootAng2 -= 6.283185307179586;
                }
                var value9: Float = ang2 - shootAng2;
                while (value9 < -3.141592653589793) {
                    value9 += 6.283185307179586;
                }
                while (value9 > 3.141592653589793) {
                    value9 -= 6.283185307179586;
                }
                value9 < -0.1 ? -0.1 : (value9 > 0.1 ? 0.1 : value9);
                };
            }
        }
        if (this.shootCount <= 0) {
            if (ownerAtRange) {
                var parentMob3: en.Mob = this.parentMob;
                var parentMobATarget5: Entity = this.parentMob.aTarget;
                var dir: Int = (parentMobATarget5 == null ? parentMob3.dir : ((parentMob3.cx + parentMob3.xr) * 24.0 > (parentMobATarget5.cx + parentMobATarget5.xr) * 24.0 ? -1 : 1));
                a = -1.57 - dir * 0.7;
                var d: Float = cast(this.skillInf.props.distance, Float) * 24.0;
                var parentMobATarget: Entity = this.parentMob.aTarget;
                this.tx = (parentMobATarget.cx + parentMobATarget.xr) * 24.0 + Math.cos(a) * d;
                var parentMobATarget2: Entity = this.parentMob.aTarget;
                this.ty = (parentMobATarget2.cy + parentMobATarget2.yr) * 24.0 - parentMobATarget2.hei * 0.5 + Math.sin(a) * d;
            } else {
                this.tx = this.parent.get_headX();
                this.ty = this.parent.get_headY() - 20.0;
            }
        }
        if (this.shootCount <= 0 && !(0.0 < this.shoot.chargeF)) {
            var tx2: Float = this.tx;
            var ty2: Float = this.ty;
            var xPx: Float = (this.cx + this.xr) * 24.0;
            var centerY: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            if (Math.sqrt((xPx - tx2) * (xPx - tx2) + (centerY - ty2) * (centerY - ty2)) >= 20.0) {
                a = Math.atan2(this.ty - (this.cy + this.yr) * 24.0, this.tx - (this.cx + this.xr) * 24.0);
                this.dx += Math.cos(a) * cast(this.skillInf.props.speed, Float);
                this.dy += Math.sin(a) * cast(this.skillInf.props.speed, Float);
            } else {
                var value12: Float = this.dx + this.bdx;
                var flag: Bool;
                if (!((value12 < 0.0 ? -value12 : value12) >= 0.02)) {
                    var value13: Float = this.dy + this.bdy;
                    flag = (value13 < 0.0 ? -value13 : value13) >= 0.02;
                } else {
                    flag = true;
                }
                if (flag) {
                    this.dx *= 0.6;
                    this.dy *= 0.6;
                }
            }
            var tx3: Float = this.tx;
            var ty3: Float = this.ty;
            var xPx2: Float = (this.cx + this.xr) * 24.0;
            var centerY2: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var flag2: Bool;
            if (Math.sqrt((xPx2 - tx3) * (xPx2 - tx3) + (centerY2 - ty3) * (centerY2 - ty3)) <= 40.0 && ownerAtRange) {
                var parentMobATarget6: Entity = this.parentMob.aTarget;
                if (parentMobATarget6 == null) {
                    value3 = 99999.0;
                } else {
                    if (parentMobATarget6 == null) {
                        distSq2 = 99999.0;
                    } else {
                        var dx: Float = this.cx + this.xr - (parentMobATarget6.cx + parentMobATarget6.xr);
                        var roundtripScale:Float = 0.020833333333333332;
                        var centerY: Float = this.cy + this.yr - roundtripScale * this.hei - (parentMobATarget6.cy + parentMobATarget6.yr - roundtripScale * parentMobATarget6.hei);
                        distSq2 = dx * dx + centerY * centerY;
                    }
                    value3 = Math.sqrt(distSq2);
                }
                flag2 = value3 <= cast(this.skillInf.props.range, Int) * 1.5;
            } else {
                flag2 = false;
            }
            if (flag2 && this.shoot.isReady()) {
                this.dx *= 0.6;
                this.dy *= 0.6;
                this.shoot.prepare(null);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.FireflyElite.__eclids;
    }
}
